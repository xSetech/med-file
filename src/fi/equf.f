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

      subroutine efequc ( fid , maa , eq , des , cret)
c
      implicit none
      save
c     
      character *(*) maa, des, eq
      integer fid, cret
      integer edfequc
c
      cret = edfequc(fid, maa, len(maa), eq, len(eq), des, len(des))
c
      return
      end
c
      subroutine efeque (fid,maa,eq,corr,n,typent,typgeo,cret)
c
      implicit none
      save
c
      character *(*) maa, eq
      integer fid, cret, corr(*), n, typent, typgeo
      integer edfeque
c
      cret = edfeque(fid, maa, len(maa), eq, len(eq), corr, 
     1     n, typent, typgeo)
c
      return
      end
c
      subroutine efequl(fid,maa,eq,corr,n,typent,typgeo,cret)
c
      implicit none
      save
c
      character *(*) maa, eq
      integer fid, cret, corr(*), n,typent, typgeo
      integer edfequl
c
      cret = edfequl(fid, maa, len(maa), eq, len(eq), corr, 
     1     n, typent, typgeo)
c
      return
      end
c
      subroutine efncor(fid,maa,eq,typent,typgeo,n,cret)
c
      implicit none
      save
c
      character *(*) maa, eq
      integer fid, cret, n,typent, typgeo
      integer edfncor
c
      n = edfncor(fid, maa, len(maa), eq, len(eq), typent,typgeo)
      if (n.lt.0) then
         cret = -1
      else
         cret =0
      endif
c
      return
      end
c
      subroutine efnequ(fid,maa,n,cret)
c
      implicit none
      save
c
      character *(*) maa
      integer fid, cret, n
      integer edfnequ
c
      n = edfnequ(fid, maa, len(maa))
      if (n.lt.0) then
         cret = -1
      else
         cret =0
      endif
c
      return
      end
c      
      subroutine efequi(fid,maa,ind,eq,des,cret)
c
      implicit none
      save
c
      character *(*) maa,eq,des
      integer fid, cret,ind
      integer edfequi
c
      cret = edfequi(fid, maa, len(maa),ind,eq,des)
c
      return
      end
c            

