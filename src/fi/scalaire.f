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

      subroutine efscac(fid,sca,type,desc,cret)
c
      implicit none
      save
c      
      character *(*) sca,desc
      integer fid, cret, type
      integer edfscac
c
      cret = edfscac (fid,sca,len(sca),type,desc,len(desc))
c      
      return
      end
c
c     Ecriture des scalaires en differenciant ENTIERS et REELS
c
      subroutine efscee(fid,sca,val,numdt,dtunit,dt,numo,cret)
c
      implicit none
      save
c      
      character *32 sca
      character*(*) dtunit
      integer fid,val,cret
      integer numdt,numo
      real*8 dt
      integer edfscee
c
      cret = edfscee(fid,sca,len(sca),val,
     1               numdt,dtunit,len(dtunit),dt,numo)
c      
      return
      end
c
c    
c     
      subroutine efscfe(fid,sca,val,numdt,dtunit,
     1                  dt,numo,cret)
c
      implicit none
      save
c      
      character *(*) sca
      character*(*) dtunit
      integer fid,cret
      integer numdt,numo
      real*8 dt
      real*8 val
      integer edfscfe
c
      cret = edfscfe(fid,sca,len(sca),val,
     1               numdt,dtunit,len(dtunit),dt,numo)
c      
      return
      end
c
c
c
c     Lecture des champs en distinguant les reels et les entiers
c     
      subroutine efscel(fid,sca,val,numdt, numo,cret)
c
      implicit none
      save
c      
      character *(*) sca
      integer fid,val,cret
      integer numdt,numo
      integer edfscel
c
      cret = edfscel(fid,sca,len(sca),val,numdt,numo)
c      
      return
      end
c
c
c
      subroutine efscfl(fid,sca,val,numdt, numo,cret)
c
      implicit none
      save
c      
      character *(*) sca
      integer fid,cret
      integer numdt,numo
      integer edfscfl
      real*8 val(*)
c
      cret = edfscfl(fid,sca,len(sca),val,numdt,numo)
c      
      return
      end
c
c
c
      subroutine efscai(fid,ind,sca,type,desc,cret)
c
      implicit none
      save
c      
      character *(*) sca,desc
      integer fid,ind,type,cret
      integer edfscai
c
      cret = edfscai(fid,ind,sca,type,desc)
c      
      return
      end
c
      subroutine efnsca(fid,n,cret)
c
      implicit none
      save
c      
      integer fid,cret,n
      integer edfnsca
c
      n = edfnsca(fid)
      if (n.lt.0) then
         cret = -1
      else
         cret = 0
      endif
c
      return
      end
c
      subroutine efnspd(fid,sca,n,cret)
c
      implicit none
      save
c      
      integer fid,n,cret
      character*32 sca
      integer edfnspd
c
      n = edfnspd(fid,sca,len(sca))
c
      if (n.lt.0) then
         cret = -1
      else
         cret = 0
      endif
c
      return
      end
c

      subroutine efspdi(fid,sca,indice,
     1                  numdt,dtunit,dt,numo,cret)
c
      implicit none
      save
c      
      integer fid,indice,numdt,numo,cret
      character*32 sca
      character*16 dtunit
      real*8 dt
      integer edfspdi
c
      cret = edfspdi(fid,sca,len(sca),indice,
     1               numdt,dtunit,dt,numo)
c
      return
      end
c
