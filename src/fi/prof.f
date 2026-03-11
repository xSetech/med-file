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

      subroutine efnpro( fid , n , cret)
c
      implicit none
      save
c
      integer fid, n, cret
      integer edfnpro
c
      n = edfnpro(fid)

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
      subroutine efproi( fid , indice , pro , n , cret)
c
      implicit none
      save
c
      integer fid,n,cret,indice
      character *(*) pro
      integer edfproi
c
      pro = ' ' 
c
      cret = edfproi (fid,indice,pro,n)
c     
      return
      end
c

      subroutine efpfle(fid,pflval,n,nom,cret)
c
      implicit none
      save
c      
      integer fid,n,cret
      integer pflval(*)
      character *(*) nom
      integer edfpfle
c
      cret = edfpfle(fid,pflval,n,nom,len(nom))
c
      return
      end
c
      

      subroutine efnpfl(fid,nom,n,cret)
c
      implicit none
      save
c      
      integer fid,cret,n
      character *(*) nom
      integer edfnpfl
c
      n = edfnpfl(fid,nom,len(nom))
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

      subroutine efpfll(fid,pflval,nom,cret)
c
      implicit none
      save
c      
      integer fid,cret
      integer pflval(*)
      character *(*) nom
      integer edfpfll
c
      cret = edfpfll(fid,pflval,nom,len(nom))
c
      return
      end
c
