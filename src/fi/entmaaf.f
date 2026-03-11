C*************************************************************************
C COPYRIGHT (C) 1999 - 2007  EDF R&D, CEA/DEN
C THIS LIBRARY IS FREE SOFTWARE; YOU CAN REDISTRIBUTE IT AND/OR MODIFY
C IT UNDER THE TERMS OF THE GNU LESSER GENERAL PUBLIC LICENSE 
C AS PUBLISHED BY THE FREE SOFTWARE FOUNDATION; 
C EITHER VERSION 2.1 OF THE LICENSE, OR (AT YOUR OPTION) ANY LATER VERSION.
C
C THIS LIBRARY IS DISTRIBUTED IN THE HOPE THAT IT WILL BE USEFUL, BUT
C WITHOUT ANY WARRANTY; WITHOUT EVEN THE IMPLIED WARRANTY OF
C MERCHANTABILITY OR FITNESS FOR A PARTICULAR PURPOSE. SEE THE GNU
C LESSER GENERAL PUBLIC LICENSE FOR MORE DETAILS.
C
C YOU SHOULD HAVE RECEIVED A COPY OF THE GNU LESSER GENERAL PUBLIC LICENSE
C ALONG WITH THIS LIBRARY; IF NOT, WRITE TO THE FREE SOFTWARE FOUNDATION,
C INC., 59 TEMPLE PLACE, SUITE 330, BOSTON, MA 02111-1307 USA
C
C**************************************************************************

      subroutine efcone (fid, maa, mdim,conn, switch, n, 
     1typent,typgeo,typcon,cret)
c
      implicit none
      save
c
      character *(*) maa
      integer fid, conn(*),typent,typgeo,typcon,cret
      integer edfcone,n,mdim, switch
c
      cret = edfcone (fid, maa ,len(maa),mdim,conn,switch,n, 
     1typent,typgeo,typcon)
c      
      return
      end
c
c
      subroutine efconl(fid, maa, mdim,conn,switch,
     1                  pfltab,psize,
     1                  typent,typgeo,typcon,cret)
c
      implicit none
      save
c
      character *(*) maa
      integer mdim
      integer fid, conn(*),typent,typgeo,typcon,cret
      integer pfltab(*), psize
      integer edfconl,switch
c
      cret = edfconl (fid, maa ,len(maa),mdim,conn,switch,
     1                pfltab,psize, 
     1                typent,typgeo,typcon)
c      
      return
      end
c
      subroutine efcooe(fid, maa, mdim, coo, modcoo,
     &                  n,typrep, 
     &                  nom,unit,cret)
c
      implicit none
      save
c
      character *(*) maa
      real*8 coo(*)
      integer fid,typrep,mdim
      integer edfcooe,n,cret,modcoo
      character *(*) nom, unit
c
c      
         cret = edfcooe (fid, maa ,len(maa),mdim,coo,modcoo,
     &                   n, typrep,nom, 16*mdim, unit, 16*mdim )
c 
      return
      end
c
      subroutine efcool(fid, maa, mdim,coo,modcoo,
     1                  numco,pfltab,psize, 
     1                  typrep,nom,unit,cret)
c
      implicit none
      save
c
      character *(*) maa
      real*8 coo(*)
      integer mdim
      integer fid,typrep,cret,modcoo
      integer pfltab(*),psize, numco
      integer edfcool
      character *(*) nom, unit
c
      cret = edfcool (fid, maa ,len(maa),mdim,coo,modcoo,
     1                numco,pfltab,psize,
     1                typrep,nom, unit)
c      
      return
      end
c
      subroutine efnome(fid, maa, nom, n, 
     1typent, typgeo,cret)
c
      implicit none
      save
c
      character *(*) maa
      character*(*) nom
      integer fid,typent, typgeo,cret
      integer edfnome,n
c
      cret = edfnome (fid, maa ,len(maa),nom, 16*n, n,
     1typent, typgeo)
c      
      return
      end
c
      subroutine efnoml(fid, maa, nom, n,  
     1typent, typgeo,cret)
c
      implicit none
      save
c
      character *(*) maa
      character*(*) nom
      integer fid,typent, typgeo,cret
      integer edfnoml,n
c
      cret = edfnoml (fid, maa ,len(maa),nom,n,
     1typent, typgeo)
c      
      return
      end
c
      subroutine efnume(fid, maa, num, n, 
     1typent, typgeo,cret)
c
      implicit none
      save
c
      character *(*) maa
      integer num(*)
      integer fid,typent, typgeo,cret
      integer edfnume, n
c
      cret = edfnume (fid, maa ,len(maa),num, n,
     1 typent, typgeo)
c      
      return
      end
c

      subroutine efnuml(fid, maa, num, n, 
     1typent, typgeo,cret)
c
      implicit none
      save
c
      character *(*) maa
      integer num(*)
      integer fid,typent, typgeo,cret
      integer edfnuml,n
c
      cret = edfnuml (fid, maa ,len(maa),num, n,
     1typent, typgeo)
c      
      return
      end
c
      subroutine efnema(fid, maa, quoi,  
     1typent, typgeo,typcon,n,cret)
c
      implicit none
      save
c
      character *(*) maa
      integer fid,typent, typgeo,cret,typcon,n,quoi
      integer edfnema
c
      n = edfnema(fid, maa ,len(maa),quoi, 
     1typent, typgeo,typcon)

      if (n.lt.0) then
         cret = -1
      else
         cret =0
      endif
c      
      return
      end
c
c
c
      subroutine efpgce(fid,maa,index,ni,conn,typent,typcon,cret)
c
      implicit none
      save
c
      character *32 maa
      integer fid, conn(*),typent,typcon,cret,index(*)
      integer edfpgce,ni
c
      cret = edfpgce(fid,maa,len(maa),index,ni,conn,typent,typcon)
c      
      return
      end
c
c
c
      subroutine efpgcl(fid,maa,index,ni,conn,typent,typcon,cret)
c
      implicit none
      save
c
      character*32 maa
      integer fid, conn(*),typent,typcon,cret,index(*)
      integer edfpgcl,ni
c
      cret = edfpgcl(fid,maa,len(maa),index,ni,conn,typent,typcon)
c      
      return
      end
c
      subroutine efpygi(fid,maa,typent,typcon,consiz,cret)
c
      implicit none
      save
c
      character*32  maa
      integer fid,typent,typcon,cret
      integer edfpygi,consiz
c
      cret = edfpygi(fid,maa,len(maa),typent,typcon,consiz)
c      
      return
      end
c
c
c
      subroutine efpece(fid,maa,indexp,np,indexf,nf,conn,typcon,cret)
c
      implicit none
      save
c
      character *32 maa
      integer fid, conn(*),typcon,cret,indexp(*),indexf(*)
      integer edfpece,np,nf
c
      cret = edfpece(fid,maa,len(maa),indexp,np,indexf,nf,conn,typcon)
c      
      return
      end
c
c
c
      subroutine efpecl(fid,maa,indexp,np,indexf,nf,conn,typcon,cret)
c
      implicit none
      save
c
      character*32 maa
      integer fid, conn(*),typcon,cret,indexp(*),indexf(*)
      integer edfpecl,np,nf
c
      cret = edfpecl(fid,maa,len(maa),indexp,np,indexf,nf,conn,typcon)
c      
      return
      end
c
      subroutine efpyei(fid,maa,typcon,nf,consiz,cret)
c
      implicit none
      save
c
      character*32 maa
      integer fid,typcon,cret
      integer edfpyei,consiz,nf
c
      cret = edfpyei(fid,maa,len(maa),typcon,nf,consiz)
c      
      return
      end
C
C
c
      subroutine eficoe(fid,maa,mdim,indices, 
     &                  n,axe,comp,unit,cret)
c
      implicit none
      save
c
      character*32 maa
      real*8 indices(*)
      integer fid,mdim,axe
      integer edficoe,n,cret
      character*(*) comp, unit
c
c      
         cret = edficoe (fid,maa,len(maa),mdim,indices,
     &                   n,axe,comp,len(comp),unit,len(unit))
c 
      return
      end
C
c
      subroutine eficol(fid,maa,mdim,indices, 
     &                  n,axe,comp,unit,cret)
c
      implicit none
      save
c
      character*32 maa
      real*8 indices(*)
      integer fid,mdim,axe
      integer edficol,n,cret
      character*16 comp, unit
c
c      
         cret = edficol (fid,maa,len(maa),mdim,indices,
     &                   n,axe,comp,len(comp),unit,len(unit))
c 
      return
      end

c
      subroutine efscoe(fid,maa,mdim,struct,cret)
c
      implicit none
      save
c
      character*32  maa
      integer struct(*)
      integer fid,cret,mdim
      integer edfscoe
c
      cret = edfscoe (fid, maa ,len(maa),mdim,struct)
c      
      return
      end

c
      subroutine efscol(fid,maa,mdim,struct,cret)
c
      implicit none
      save
c
      character*32  maa
      integer struct(*)
      integer fid,cret,mdim
      integer edfscol
c
      cret = edfscol (fid, maa ,len(maa),mdim,struct)
c      
      print *,mdim,struct(1),struct(2)
      return
      end
