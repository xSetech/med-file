/*  This file is part of MED.
 *
 *  COPYRIGHT (C) 1999 - 2025  EDF R&D, CEA/DEN
 *  MED is free software: you can redistribute it and/or modify
 *  it under the terms of the GNU Lesser General Public License as published by
 *  the Free Software Foundation, either version 3 of the License, or
 *  (at your option) any later version.
 *
 *  MED is distributed in the hope that it will be useful,
 *  but WITHOUT ANY WARRANTY; without even the implied warranty of
 *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 *  GNU Lesser General Public License for more details.
 *
 *  You should have received a copy of the GNU Lesser General Public License
 *  along with MED.  If not, see <http://www.gnu.org/licenses/>.
 */

/* #define MED_PERF_MEASUREMENT */

#ifndef MED_ACTIVATE_COMPARISON
#define MED_ACTIVATE_COMPARISON 1
#else
#define MED_ACTIVATE_COMPARISON 0
#endif

#if    MED_ACTIVATE_COMPARISON == 1
#ifdef MED_PERF_MEASUREMENT
#error "Defining comparaison mode for performance measurement will be under performing !"
#endif
#endif

#ifdef DEF_LECT_ECR
#define MODE_ACCES MED_ACC_RDWR
#elif DEF_LECT_AJOUT
#define MODE_ACCES MED_ACC_RDEXT
#else
#define MODE_ACCES MED_ACC_CREAT
#warning "Not file open mode has been set, using MED_ACC_CREAT mode."
#endif

#ifndef FILE_INTERLACING_MODE
#define FILE_INTERLACING_MODE MED_UNDEF_INTERLACE
/* #warning "Defining file interlacing mode as memory interlacing mode..." */
#else
#warning "Defining a specific file interlacing mode.."
#if  MED_ACTIVATE_COMPARISON == 0
#error "Defining a spectific file interlacing mode will be under performing !"
#endif
#endif

#define MAX(a,b) ((a) > (b) ? (a) : (b))

#define MESGERR 1

#include <med.h>
#include "med_utils.h"
#include "med_config.h"

#include <stdlib.h>
#include <string.h>
#include <assert.h>

#ifdef PPRO_NT_CALL
// Windows Header Files:
# include <windows.h>
# include <Lmcons.h>
# include <sys/timeb.h>
# include <time.h>
#else

# if HAVE_SYS_TIME_H
#  include <sys/time.h>
# endif

#include <time.h>

#ifndef HAVE_UNISTD_H
#error "unistd.h required."
#endif
#include <unistd.h>
#endif 

#include "getBlocksOfEntitiesPartition.h"
#include "generateDatas.h"
#include "generateFilterArray.h"


/* Transmit mpi and persistent information		*/
/* from main to successive calls to generateFieldFile	*/
typedef struct {
  MPI_Info info;
  MPI_Comm comm;
  int      mpi_size;
  int      mpi_rank;
  med_int  nentitiesfiltered;
  med_int *filterarray;
  med_int constituentselect;
} COM_info;

/* DEFAULT VALUES FOR OPTIONS */
med_size      __nbblocksperproc       = 0;
med_size      __nentities             = 0;
med_size      __nvaluesperentity      = 0;
med_size      __nconstituentpervalue  = 0;
med_size      __profilearraysize      = -1;
med_size      __constituentselect     = MED_ALL_CONSTITUENT;
static int parse_args(int argc, char **argv);


static char         *_MED_MODE_SWITCH_MSG[3]={"MED_FULL_INTERLACE",  "MED_NO_INTERLACE", "MED_UNDEF_INTERLACE", };
static char         *_MED_STORAGE_MODE_MSG[3]={"MED_NO_STMODE", "MED_GLOBAL_STMODE",  "MED_COMPACT_STMODE"};

med_err generateFieldFile( const med_size nentities, const med_size nvaluesperentity, const med_size nconstituentpervalue,
                           const med_switch_mode constituentmode,GetBlocksOfEntitiesType getBlockOfEntities, const med_int nbblocksperproc,
                           GenerateDataType generateDatas,
                           const med_storage_mode storagemode, const med_size profilearraysize,  const char * const fieldnameprefix,  COM_info * const cominfo ) {


/*     static int   _fileno=0; */
    med_err          _ret=-1;
    char             _filename   [255]="";

    /* The used Mesh is fixed */
    char             _meshname[MED_NAME_SIZE+1]="Empty mesh";
    med_int          _meshdim=3;
    char             _meshcomponentname[3*MED_SNAME_SIZE+1] = "x               y               z               ";
    char             _meshcomponentunit[3*MED_SNAME_SIZE+1] = "cm              cm              cm              ";
    
    char             _fieldname        [MED_NAME_SIZE+1]        = "";
    char             *componentname, *componentunit;
    char             _profilename[MED_NAME_SIZE+1]              = MED_NO_PROFILE;
    med_int           *_profilearray=0;
    med_int          _i=0, _j=0, _k=0;
    med_int          _firstdim=0, _lastdim=0;

    int              _lastusedrank=0;
    med_size         _blocksize=0, _lastblocksize=0, _count=0, _stride=0, _start=0;
    med_float        *_arrayvalues;
    med_filter       filter         = MED_FILTER_INIT;
    med_size         _nusedentities = nentities;
    med_size         _io_count      = nbblocksperproc;
    med_idt          _fidseq, _fid;
    med_switch_mode  _fileinterlacingmode = MED_UNDEF_INTERLACE;
    MPI_Info         info     = cominfo->info;     
    MPI_Comm         comm     = cominfo->comm;
    int              mpi_size = cominfo->mpi_size;
    int              mpi_rank = cominfo->mpi_rank;

    med_geometry_type     _geotype       = MED_TRIA6;
    med_int               _geodim        = _geotype/100;
    med_int               _geonnodes     = _geotype%100;
    char       _ipointname[MED_NAME_SIZE+1];
    med_float* _ipointrefcoo = 0;
    med_int    _ipoint       = nvaluesperentity;
    med_float* _ipointcoo    = 0;
    med_float* _ipointwg     = 0;

#ifdef MED_PERF_MEASUREMENT
    double  read_bw, write_bw;
    double  stim, etim;
    double  write_tim = 0;
    double  read_tim  = 0;
    double  max_read_tim, max_write_tim;
    double  min_read_tim, min_write_tim;
    double  ave_read_tim, ave_write_tim;
#endif

    sprintf(_filename,"%s_CPU-%03d_@_%s_%s.med",fieldnameprefix,mpi_size,_MED_MODE_SWITCH_MSG[constituentmode],_MED_STORAGE_MODE_MSG[storagemode]);
    /*     SSCRUTE(_filename); */
    
    /* Ouverture du fichier en mode parallel */
    if ((_fid = MEDparFileOpen(_filename, MODE_ACCES ,comm, info)) < 0){
      MED_ERR_(_ret,MED_ERR_OPEN,MED_ERR_FILE,_filename);
      goto ERROR;
    }

    if (MEDmeshCr( _fid,_meshname,_meshdim,_meshdim, MED_UNSTRUCTURED_MESH,
                   "Un maillage pour le test parallel","s", MED_SORT_DTIT,
                   MED_CARTESIAN, _meshcomponentname, _meshcomponentunit) < 0) {
      MED_ERR_(_ret,MED_ERR_CREATE,MED_ERR_MESH,_meshname);
      goto ERROR;
    };
 
    componentname = (char*) malloc((nconstituentpervalue*MED_SNAME_SIZE+1)*sizeof(char));
    componentunit = (char*) malloc((nconstituentpervalue*MED_SNAME_SIZE+1)*sizeof(char));
    /*TODO : Compléter le nom */
    strcpy(componentname,"");
    strcpy(componentunit,"");
    strcpy(_fieldname,fieldnameprefix);
    if ( MEDfieldCr(_fid,_fieldname,MED_FLOAT64,nconstituentpervalue,componentname,componentunit,"s",_meshname ) < 0) {
      MED_ERR_(_ret,MED_ERR_CREATE,MED_ERR_FIELD,_fieldname);
      goto ERROR;
    };
    free(componentname);
    free(componentunit);


    /* LOCALIZATION OF INTEGRATION POINTS */
    if ( _ipoint > 1 ) {

      MESSAGE("Creating a localization of integration points...");
      strcpy(_ipointname,_fieldname);
      strcat(_ipointname,"_loc");

      /*Attention ancienne spec*/
      _ipointrefcoo = (med_float *) calloc(_geodim*_geonnodes,sizeof(med_float));
      _ipointcoo    = (med_float *) calloc(_ipoint*_geodim,sizeof(med_float));
      _ipointwg     = (med_float *) calloc(_ipoint,sizeof(med_float));

      if (MEDlocalizationWr(_fid, _ipointname, _geotype, _geotype/100, _ipointrefcoo, constituentmode,
                            _ipoint, _ipointcoo, _ipointwg, MED_NO_INTERPOLATION, MED_NO_MESH_SUPPORT ) < 0) {
        MED_ERR_(_ret,MED_ERR_CREATE,MED_ERR_LOCALIZATION,_ipointname);
        ISCRUTE_int(constituentmode);
        goto ERROR;
      }
      free(_ipointrefcoo );
      free(_ipointcoo    );
      free(_ipointwg     );

    } else {
      strcpy(_ipointname,MED_NO_LOCALIZATION);
    }

    /* CREATING A PROFILE */
    /* ISCRUTE(profilearraysize); */
    if (profilearraysize) {
      MESSAGE("Creating a profile...");

      strcpy(_profilename,_fieldname);strcat(_profilename,"_profile");

      _profilearray = (med_int*) calloc(profilearraysize,sizeof(med_int));

      /* TODO : générer un profil à trous, cf: création du filtre*/
      for (_i=0; _i < profilearraysize; ++_i) _profilearray[_i]=_i+1;
      
      if ( MEDprofileWr(_fid,_profilename,profilearraysize,_profilearray) < 0) {
        MED_ERR_(_ret,MED_ERR_CREATE,MED_ERR_PROFILE,_profilename);
        goto ERROR;
      };
      _nusedentities = profilearraysize;
    } else {
      MESSAGE("No use of profile...");
      strcpy(_profilename,MED_NO_PROFILE);
    }


    MESSAGE("Generating partition...");
    getBlockOfEntities ( mpi_rank , mpi_size, _nusedentities,
                         &_start, &_stride, &_io_count, &_blocksize,
                         &_lastusedrank, &_lastblocksize);

    _count=_io_count;
    MESSAGE("Generating filter...");

    /* Choisi une composante ou toutes les composantes */
    if ( MED_ACTIVATE_COMPARISON) {
      if ( cominfo->constituentselect == MED_UNDEF_CONSTITUENT) {
        cominfo->constituentselect = 1 + (int) (nconstituentpervalue * (random() / (RAND_MAX + 1.0)));
        if (cominfo->constituentselect > nconstituentpervalue ) cominfo->constituentselect = MED_ALL_CONSTITUENT;
      }
    } else 
      cominfo->constituentselect = MED_ALL_CONSTITUENT;
    
    /* MEDfilterSetFileInterlacing peut-etre appelée avant MEDfilter...Cr */
    /* (solution potentiellement moins couteuse)                          */ 
    /* if ( FILE_INTERLACING_MODE == MED_UNDEF_INTERLACE ) { */
    /*   _fileinterlacingmode = constituentmode; */
    /* } else */
    /*   _fileinterlacingmode = FILE_INTERLACING_MODE; */
    /* MEDfilterSetFileInterlacing(_fid,&filter,_fileinterlacingmode); */

    if ( MEDfilterBlockOfEntityCr(_fid, nentities, nvaluesperentity, nconstituentpervalue,
                                  /* MED_ALL_CONSTITUENT, constituentmode, storagemode, _profilename, */
				  cominfo->constituentselect, constituentmode, storagemode, _profilename,
                                  _start,_stride,_count,_blocksize,_lastblocksize,  &filter) < 0 ) {
        MED_ERR_(_ret,MED_ERR_CREATE,MED_ERR_FILTER,"");
        goto ERROR;
    }

    /* MEDfilterSetFileInterlacing peut-etre appelée après MEDfilter...Cr */
    /* (solution plus couteuse mais teste plus  )                         */ 
    if ( FILE_INTERLACING_MODE == MED_UNDEF_INTERLACE ) {
      _fileinterlacingmode = constituentmode;
    } else
      _fileinterlacingmode = FILE_INTERLACING_MODE;
    MEDfilterSetFileInterlacing(_fid,&filter,_fileinterlacingmode);
    
    MESSAGE("Generating datas...");
    /* ISCRUTE(profilearraysize); */
    generateDatas(mpi_rank, _lastusedrank, sizeof(med_float),
                  storagemode, profilearraysize, _profilearray,
                  _start, _stride, _count, _blocksize, _lastblocksize,
                  nentities, nvaluesperentity, nconstituentpervalue,
                  &_arrayvalues );

    MESSAGE("Writing field...");
#ifdef MED_PERF_MEASUREMENT
    MPI_Barrier(MPI_COMM_WORLD);
    stim = MPI_Wtime();
#endif
    
    if ( MEDfieldValueAdvancedWr(_fid,_fieldname,MED_NO_DT,MED_NO_IT,0.0, MED_CELL, _geotype,
                                 _ipointname, &filter, (unsigned char*)_arrayvalues ) < 0) {
      MED_ERR_(_ret,MED_ERR_WRITE,MED_ERR_FIELD,_fieldname);
      ISCRUTE(mpi_rank);
      goto ERROR;
    }
#ifdef MED_PERF_MEASUREMENT
    
    etim = MPI_Wtime();
    write_tim = (etim - stim);
    MPI_Allreduce(&write_tim, &max_write_tim, 1, MPI_DOUBLE, MPI_MAX, MPI_COMM_WORLD);
    MPI_Allreduce(&write_tim, &min_write_tim, 1, MPI_DOUBLE, MPI_MIN, MPI_COMM_WORLD);
    MPI_Allreduce(&write_tim, &ave_write_tim, 1, MPI_DOUBLE, MPI_SUM, MPI_COMM_WORLD);
    ave_write_tim = ave_write_tim / mpi_size; /*TODO : / par le nbre de proc vraiment utilisés .*/

    if ( (mpi_rank == 0) ) {
      
      FILE *     _perffile;
      char       _perffilename[255]="";
      int64_t    _write_size = _nusedentities*nvaluesperentity*nconstituentpervalue*sizeof(med_float);
      write_bw = (double)((int64_t)(_write_size)) / (max_write_tim * 1000000.0);

      sprintf(_perffilename,"%s_CPU-%03d_@_%s_%s.perf",fieldnameprefix,mpi_size,_MED_MODE_SWITCH_MSG[constituentmode],
              _MED_STORAGE_MODE_MSG[storagemode]);
      _perffile=fopen(_perffilename, "w");
      
      fprintf(_perffile, "# total_size = %ld\n", (long)(_write_size));
      fprintf(_perffile, "# Write:  min_time = %f, max_time = %f, mean_time = %f\n", min_write_tim, max_write_tim,
              ave_write_tim);
      fprintf(_perffile, "Write bandwidth = %f Mbytes/sec\n", write_bw);
      
      fclose(_perffile);

    }
#endif

    /* Test de lecture du même fichier avec filtre simple par un seul processeur */
    /* TODO : Créer MEDflush */
    H5Fflush(_fid, H5F_SCOPE_GLOBAL );

    /*Le flush suffit pas besoin de synchroniser les processus : MPI_Barrier(MPI_COMM_WORLD); */
    if (mpi_rank == 0 && MED_ACTIVATE_COMPARISON ) {
      MESSAGE("Reading field...");


      med_int    _nentitiesarrayvalues=0;
      med_float  *_filteredarrayvalues=NULL;
      med_filter filter2=MED_FILTER_INIT;
      int        _ind=0;
      FILE *     _asciifile;
      char       _asciifilename[255]="";


      if ((_fidseq = MEDfileOpen(_filename, MED_ACC_RDONLY )) < 0){
        MED_ERR_(_ret,MED_ERR_OPEN,MED_ERR_FILE,_filename);
        goto ERROR;
      }

      sprintf(_asciifilename,"%s_CPU-%03d_@_%s_%s.ascii",fieldnameprefix,mpi_size,_MED_MODE_SWITCH_MSG[constituentmode],_MED_STORAGE_MODE_MSG[storagemode]);
      _asciifile=fopen(_asciifilename, "w");

      /* ISCRUTE(profilearraysize); */
      /*Génère un filtre de selection simple s'il n'a pas déjà été généré lors d'un précédent appel */
      /*TODO : Déplacer cette appel dans le main après avoir externaliser la génération du profile */
      if (!(cominfo->filterarray))
        if ( generateFilterArray(  nentities,  nvaluesperentity, nconstituentpervalue,
                                   profilearraysize, _profilearray,
                                   &(cominfo->nentitiesfiltered), &(cominfo->filterarray) ) < 0 ) {
          goto ERROR;
        }

      ISCRUTE(cominfo->nentitiesfiltered);
      /*Stocke le filtre utilisé dans le fichier .ascii*/
      for (_i=0; _i < cominfo->nentitiesfiltered; ++_i ) {
/*      ISCRUTE(cominfo->filterarray[_i]); */
        fprintf(_asciifile,"%d ",cominfo->filterarray[_i]) ;
      }
      fprintf(_asciifile,"\n") ;


      /*Pas de profile possible (profilearraysize == 0) en MED_GLOBAL_STMODE sur un fichier géré en parallel */
      if ( profilearraysize ) {
        _nentitiesarrayvalues = profilearraysize;
      } else {
        _nentitiesarrayvalues = nentities;
      }

      /*Attention allocation mémoire potentiellement grosse car réalisée uniquement par le processus 0
       qui rassemble les données.*/
      /* C'est une taille maxi qui ne prend pas en compte le COMPACT+filter */
      /* TODO : Ajuster la taille au storage_mode*/
      _filteredarrayvalues = (med_float*) malloc(_nentitiesarrayvalues*
                                                 nvaluesperentity*
                                                 nconstituentpervalue*sizeof(med_float));

      /* Permet de vérifier une erreur d'indiçage après la lecture */
      for (_i=0;_i<_nentitiesarrayvalues*nvaluesperentity*nconstituentpervalue; ++_i)
        _filteredarrayvalues[_i]=-_i;
      
      if ( cominfo->constituentselect != MED_ALL_CONSTITUENT) {
        _firstdim = cominfo->constituentselect-1;
        _lastdim  = cominfo->constituentselect;
      } else {
        _firstdim = 0;
        _lastdim  = nconstituentpervalue;
      }

      ISCRUTE(cominfo->constituentselect);
      fprintf(_asciifile,"%s : %d \n","Number of constituents selected", cominfo->constituentselect);
      
      /*Création d'un filtre de sélection simple, pour une lecture séquentielle par le processys 0*/
      if ( MEDfilterEntityCr(_fidseq, nentities, nvaluesperentity, nconstituentpervalue,
                             /* MED_ALL_CONSTITUENT, constituentmode, storagemode, _profilename, */
                             cominfo->constituentselect, constituentmode, storagemode, _profilename,
                             cominfo->nentitiesfiltered,cominfo->filterarray, &filter2) < 0 ) {
        MED_ERR_(_ret,MED_ERR_CREATE,MED_ERR_FILTER,"");
        goto ERROR;
      }

      if ( MEDfieldValueAdvancedRd(_fidseq,_fieldname,MED_NO_DT,MED_NO_IT, MED_CELL, _geotype,
                                   &filter2, (unsigned char*)_filteredarrayvalues ) < 0) {
        MED_ERR_(_ret,MED_ERR_READ,MED_ERR_FIELD,_fieldname);
        ISCRUTE(mpi_rank);
        goto ERROR;
      }

      /*AFFICHAGE TOUJOURS EN FULL INTERLACE QUELQUES SOIENT LES COMBINAISONS*/
      /*TODO : Externaliser l'affichage*/
      if ( storagemode == MED_GLOBAL_STMODE ) {
        switch (constituentmode) {
        case MED_FULL_INTERLACE:
          for (_i=0; _i < cominfo->nentitiesfiltered; ++_i)
            for (_j=0; _j < nvaluesperentity; ++_j)
              /* for (_k=0; _k < nconstituentpervalue; ++_k) { */
              for (_k=_firstdim; _k < _lastdim; ++_k) {
                _ind = (cominfo->filterarray[_i]-1)*nvaluesperentity*nconstituentpervalue+ _j*nconstituentpervalue+_k;
/*              fprintf(stdout,"%s%3d%s = %f\n","_filteredarrayvaluesFULLGLB[",_ind,"]",_filteredarrayvalues[_ind]) ; */
                fprintf(_asciifile,"%f\n",_filteredarrayvalues[_ind]) ;
              }
          break;
        case MED_NO_INTERLACE:
          for (_j=0; _j < cominfo->nentitiesfiltered; ++_j)
            for (_k=0; _k < nvaluesperentity; ++_k)
              /* for (_i=0; _i < nconstituentpervalue; ++_i) { */
              for (_i=_firstdim; _i < _lastdim; ++_i) {
                _ind =_i*nentities*nvaluesperentity+ (cominfo->filterarray[_j]-1)*nvaluesperentity +_k;
/*              fprintf(stdout,"%s%3d%s = %f\n","_filteredarrayvaluesNOGLB[",_ind,"]",_filteredarrayvalues[_ind]); */
                fprintf(_asciifile,"%f\n",_filteredarrayvalues[_ind]);
              }
          break;
        }
      }  else
        switch (constituentmode) {
        case MED_FULL_INTERLACE:
          for (_i=0; _i < cominfo->nentitiesfiltered; ++_i )
            for (_j=0; _j < nvaluesperentity; ++_j)
              /* for (_k=0; _k < nconstituentpervalue; ++_k) { */
              for (_k=_firstdim; _k < _lastdim; ++_k) {
                _ind = _i*nvaluesperentity*nconstituentpervalue+_j*nconstituentpervalue+_k;
/*              fprintf(stdout,"%s%3d%s = %f\n","_filteredarrayvaluesFULLCP[",_ind,"]",_filteredarrayvalues[_ind]) ; */
                fprintf(_asciifile,"%f\n",_filteredarrayvalues[_ind]) ;
          }
          break;
        case MED_NO_INTERLACE:
          for (_j=0; _j < cominfo->nentitiesfiltered; ++_j)
            for (_k=0; _k < nvaluesperentity; ++_k)
              /* for (_i=0; _i < nconstituentpervalue; ++_i) { */
              for (_i=_firstdim; _i < _lastdim; ++_i) {
                _ind =_i*cominfo->nentitiesfiltered*nvaluesperentity+ _j*nvaluesperentity +_k;
                /* _ind =_i*_nentitiesarrayvalues*nvaluesperentity+ (_filterarray[_j]-1)*nvaluesperentity +_k; */
/*              fprintf(stdout,"%s%3d%s = %f\n","_filteredarrayvaluesNOCP[",_ind,"]",_filteredarrayvalues[_ind]); */
                fprintf(_asciifile,"%f\n",_filteredarrayvalues[_ind]);
              }
          break;
        }


      free(_filteredarrayvalues);

      fclose(_asciifile);

      if ( MEDfilterClose(&filter2) < 0 ) {
        MED_ERR_(_ret,MED_ERR_CLOSE,MED_ERR_FILTER,"");
        goto ERROR;
      }

    } /*fin if (mpi_rank == 0) */

  if ( MEDfilterClose(&filter) < 0 ) {
    MED_ERR_(_ret,MED_ERR_CLOSE,MED_ERR_FILTER,"");
    goto ERROR;
  }


    _ret=0;
  ERROR:
    if (_arrayvalues)     free(_arrayvalues);
    if (profilearraysize) free(_profilearray);

    if (  MEDfileClose(_fid) < 0) {
      MED_ERR_(_ret,MED_ERR_CLOSE,MED_ERR_FILE,""); _ret = -1;
    }

    if (mpi_rank == 0 && MED_ACTIVATE_COMPARISON) {
      if (  MEDfileClose(_fidseq) < 0) {
        MED_ERR_(_ret,MED_ERR_CLOSE,MED_ERR_FILE,""); _ret = -1;
      }
    }

    return _ret;
}



int main (int argc, char **argv)


{
  med_err _ret = 0;
  
  COM_info _cominfo;
  _cominfo.comm               = MPI_COMM_WORLD;
  _cominfo.info               = MPI_INFO_NULL;
  _cominfo.nentitiesfiltered  = 0;
  _cominfo.filterarray        = NULL;
  _cominfo.constituentselect  = MED_UNDEF_CONSTITUENT;

  MPI_Init(&argc, &argv);
  MPI_Comm_size(MPI_COMM_WORLD, &(_cominfo.mpi_size));
  MPI_Comm_rank(MPI_COMM_WORLD, &(_cominfo.mpi_rank));

  parse_args(argc,argv);

  med_size      _nbblocksperproc       = __nbblocksperproc     ;
  med_size      _nentities             = __nentities           ;
  med_size      _nvaluesperentity      = __nvaluesperentity    ;
  med_size      _nconstituentpervalue  = __nconstituentpervalue;
  /* Pour que les 4 fichiers générés soient identiques, 
     on désactive l'utilisation des profils 
     qui ne sont pas utilisables en mode GLOBAL et // */
  med_size      _profilearraysize=_nentities/2;
  if ( __profilearraysize >= 0 )
                _profilearraysize      = __profilearraysize;
  med_size      _pflsize               = _profilearraysize;
  ISCRUTE_long(_profilearraysize);
  med_size      _constituentselect     = MED_ALL_CONSTITUENT;
  if ( (0 <= __constituentselect) && ( __constituentselect <= _nconstituentpervalue) )
    _constituentselect     = __constituentselect;
  _cominfo.constituentselect  = _constituentselect;
  ISCRUTE_long(_constituentselect);
  
  if (_cominfo.mpi_rank == 0 ) {
    struct tm *_tm ;
    time_t _tt=time(0);
    _tm = localtime(&_tt);

    srandom((*_tm).tm_sec * (*_tm).tm_min );
    if (!_nbblocksperproc     ) _nbblocksperproc      = 1 + (int) (_cominfo.mpi_size * (random() / (RAND_MAX + 1.0)));
    if (!_nentities           ) _nentities            = 1 + (int) (1000.0 * (random() / (RAND_MAX + 1.0)));
    if (!_nvaluesperentity    ) _nvaluesperentity     = 1 + (int) (11.0 * (random() / (RAND_MAX + 1.0)));
    if (!_nconstituentpervalue) _nconstituentpervalue = 1 + (int) (7.0 * (random() / (RAND_MAX + 1.0)));
  }

  if ( (sizeof(med_size)%(sizeof(MPI_LONG)))==0 ) {
    MPI_Bcast(&_nbblocksperproc      , sizeof(med_size)/sizeof(MPI_LONG), MPI_LONG, 0, MPI_COMM_WORLD);
    MPI_Bcast(&_nentities            , sizeof(med_size)/sizeof(MPI_LONG), MPI_LONG, 0, MPI_COMM_WORLD);
    MPI_Bcast(&_nvaluesperentity     , sizeof(med_size)/sizeof(MPI_LONG), MPI_LONG, 0, MPI_COMM_WORLD);
    MPI_Bcast(&_nconstituentpervalue , sizeof(med_size)/sizeof(MPI_LONG), MPI_LONG, 0, MPI_COMM_WORLD);
  } else {
    assert(sizeof(med_size) == (sizeof(MPI_LONG)));
  }

  char    _fieldnameprefix[256] = "";
  sprintf(_fieldnameprefix,"NENT-%03llu_NVAL-%03llu_NCST-%03lld_NBL-%03llu",
          _nentities, _nvaluesperentity, _nconstituentpervalue, _nbblocksperproc);

  GenerateDataType generateDatas = 0;
  med_switch_mode  _switchmode  = MED_UNDEF_INTERLACE;
  med_storage_mode _storagemode = MED_UNDEF_STMODE;

  for (_switchmode = MED_FULL_INTERLACE ; _switchmode <= MED_NO_INTERLACE; ++_switchmode) {

    if ( _switchmode == MED_FULL_INTERLACE )
      generateDatas = generateFullIDatas;
    else
      generateDatas = generateNoIDatas;

    /* for (_storagemode = MED_GLOBAL_STMODE ; _storagemode <= MED_COMPACT_STMODE; ++_storagemode) { */
    /* On itére d'abord par le mode COMPACT car la généreration du filtre pour la lecture du processus 0  */
    /* est réutilisé lors des itérations suivantes. Il ne doit pas être d'une taille supérieure aux
       nombres d'entités du profil. */
    for (_storagemode = MED_COMPACT_STMODE ; _storagemode >= MED_GLOBAL_STMODE; --_storagemode) {

      if ( _storagemode == MED_GLOBAL_STMODE ) _pflsize=0; else  _pflsize=_profilearraysize;

      SSCRUTE(_MED_MODE_SWITCH_MSG[_switchmode]);SSCRUTE(_MED_STORAGE_MODE_MSG[_storagemode]);
      if ( generateFieldFile( _nentities,  _nvaluesperentity, _nconstituentpervalue,
                              _switchmode, getCyclicBlocksOfEntities, _nbblocksperproc, generateDatas,
                              _storagemode, _pflsize,  _fieldnameprefix, & _cominfo) < 0 ) {
        MED_ERR_(_ret,MED_ERR_WRITE,MED_ERR_FIELD,_fieldnameprefix);
        ISCRUTE(_cominfo.mpi_rank);
        goto ERROR;
      }

    }
  }

  _ret = 0;
 ERROR:

  if ( _cominfo.filterarray != NULL ) free( _cominfo.filterarray );

  /*pour arch. BLueGene : Sync entre GPFS et LSF : sleep(360) */

  /* MPI_Finalize must be called AFTER MEDclose which may use MPI calls */
  MPI_Finalize();

  /* Catcher l'erreur en retour mpirun  et .sh*/
  return _ret;
}




static int
parse_args(int argc, char **argv)
{
    int c;

    while ((c = getopt(argc, argv, "n:v:c:b:p:s:")) != EOF) {
        switch (c) {
            case 'n':
                __nentities = atol(optarg);
                break;
            case 'v': /* nval per entity */
                __nvaluesperentity = atol(optarg);
                break;
            case 'c': /* nb constituents per value */
                __nconstituentpervalue = atol(optarg);
                break;
            case 'b': /* nb block */
                __nbblocksperproc = atol(optarg);
                break;
            case 'p': /* taille du profile */
                __profilearraysize = atol(optarg);
                break;
            case 's': /* sélection d'une constituent */
                __constituentselect = atol(optarg);
                break;
            case '?': /* unknown */
            default:
                break;
        }
    }

    return (0);
}
