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

      subroutine efngau( fid , n , cret)
c
      implicit none
      save
c
      integer fid, n, cret
      integer edfngau
c
      n = edfngau(fid)

      if (n.lt.0) then
         cret = -1
      else
         cret = 0
      endif
c
      return
      end
c
c
c
      subroutine efgaui( fid , indice , locname, typgeo, ngauss , cret)
c
      implicit none
      save
c
      integer fid,indice,typgeo,ngauss,cret
      character *(*) locname
      integer edfgaui
c
      locname = ' ' 
c
      cret = edfgaui (fid,indice,locname,typgeo,ngauss)
c     
      return
      end
c
c
c
      subroutine efgaue( fid, typgeo, refcoo, mode_coo, ngauss,
     1                  gscoo, wg, locname,cret)
c
      implicit none
      save
c      
      integer fid,typgeo,mode_coo,ngauss,cret
      real*8 refcoo(*),gscoo(*),wg(*)
      character *(*) locname
      integer edfgaue
c
      cret = edfgaue( fid, typgeo, refcoo, mode_coo, ngauss,
     1                gscoo, wg, locname,len(locname))
c
      return
      end
c
c
c
      subroutine efgaul( fid, refcoo, gscoo, wg, 
     1                   mode_coo, locname, cret)
c
      implicit none
      save
c      
      integer fid,mode_coo,cret
      real*8 refcoo(*),gscoo(*),wg(*)
      character *(*) locname
      integer edfgaul 
c
      cret = edfgaul(fid, refcoo, gscoo, wg, 
     1     mode_coo, locname, len(locname), cret)
c
      return
      end
c
