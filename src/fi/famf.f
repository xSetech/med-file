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

      subroutine effamc(fid,maa,fam,num,attid,attval,attdes,
     1     natt, gro,ngro,cret)
c
      implicit none
      save
c 
      integer fid,num,attid(*),attval(*),natt,ngro,cret
      character *(*) maa,fam,attdes
      character *80 gro(*)
      integer edffamc
c
      cret = edffamc (fid,maa,len(maa),fam,len(fam),
     1     num,attid,attval,attdes, 200 * natt ,natt,
     2     gro, 80 * ngro ,ngro)
c      
      return
      end
c
      subroutine effame(fid,maa,fam,n,typent,typgeo,cret)
c
      implicit none
      save
c
      integer fid,fam(*),n,typent,typgeo,cret
      character *(*) maa
      integer edffame
c      
      cret = edffame(fid,maa,len(maa),fam,n,typent,typgeo)
c
      return
      end
c
      subroutine effaml(fid,maa,fam,n,typent,typgeo,cret)
c
      implicit none
      save
c
      integer fid,fam(*),n,typent,typgeo,cret
      character *(*) maa
      integer edffaml
c      
      cret = edffaml(fid,maa,len(maa),fam,n,typent,typgeo)
c
      return
      end
c      
      subroutine effami(fid,maa,ind,fam,num,attid,attval,attdes,
     1     natt,gro,ngro,cret)
c
      implicit none
      save
c 
      integer fid,num,attid(*),attval(*),natt,ngro,cret,ind
      character *(*) maa,fam,attdes,gro
      integer edffami
c
      cret = edffami (fid,maa,len(maa),ind,fam,
     1     num,attid,attval,attdes,natt,
     2     gro, ngro)
c      
      return
      end
c      
      subroutine efnfam(fid,maa,n,cret)
c
      implicit none
      save
c
      integer fid,n,cret
      character *(*) maa
      integer edfnfam
c
      n = edfnfam(fid,maa,len(maa))
      if (n.lt.0) then
         cret = -1
      else
         cret = 0
      endif
c
      return
      end
c

      subroutine efngro(fid,maa,ind,n,cret)
c
      implicit none
      save
c
      integer fid,ind,n,cret
      character *(*) maa
      integer edfngro
c
      n = edfngro(fid,maa,len(maa),ind)
      if (n.lt.0) then
         cret = -1
      else
         cret = 0
      endif
c
      return
      end
c

      subroutine efnatt(fid,maa,ind,n,cret)
c
      implicit none
      save
c
      integer fid,ind,n,cret
      character *(*) maa
      integer edfnatt
c
      n = edfnatt(fid,maa,len(maa),ind)
      if (n.lt.0) then
         cret = -1
      else
         cret = 0
      endif
c
      return
      end
c
      

