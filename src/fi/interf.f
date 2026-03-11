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

        subroutine efnent(fid,maa,typent,typcon,cret)
c
        implicit none
        save
c
        integer fid, typent, typcon, cret
        character*(*) maa
        integer edfnent
c
        cret = edfnent(fid,maa,len(maa),typent,typcon)
c
        end
c
c
c
	subroutine efnoel(fid,maa,mdim,coo,modcoo,rep,nomcoo,
     &                  unicoo,nom,inom,num,inum,fam,nnoe,cret)
c
	implicit none
	save
c
	integer fid,mdim,rep,nnoe,cret,modcoo
        integer num(*),fam(*)
 	integer edfnoel
	logical inom,inum
	real*8 coo(*)
	character*(*) maa,nomcoo,unicoo,nom
	integer pnom,pnum
c
	cret = edfnoel(fid,maa,len(maa),mdim,coo,modcoo,
     &                 rep,nomcoo,
     &                 unicoo,nom,pnom,num,pnum,fam,nnoe)
c
	if (pnom .eq. 1) then
	  inom = .TRUE.
	else
	  inom = .FALSE.
	endif
c
	if (pnum .eq. 1) then
	  inum = .TRUE.
	else
	  inum = .FALSE.
	endif
c
	end
c
c
	subroutine efnoee(fid,maa,mdim,coo,modcoo,rep,nomcoo,unicoo,
     &                  nom,inom,num,inum,fam,nnoe,cret)
c
	implicit none
	save
c
	integer fid,mdim,rep,nnoe,cret,modcoo
        integer num(*),fam(*)
 	integer edfnoee
	logical inom,inum
	real*8 coo(*)
	character*(*) maa,nomcoo,unicoo,nom
	integer pnom,pnum
c
	if (inom) then
	  pnom = 1
	else
	  pnom = 0
	endif
c
	if (inum) then
	  pnum = 1
	else
	  pnum = 0
	endif	
	cret = edfnoee(fid,maa,len(maa),mdim,coo,modcoo,
     &               rep,nomcoo,
     &               8*mdim,unicoo,
     &               8*mdim,nom,8*nnoe,
     &               pnom,num,pnum,fam,nnoe)
c
	end
c
c
	subroutine efelee (fid,maa,mdim,conn,switch,nom,inom,
     &                     num,inum,fam,nele,typent,typgeo,
     &                     typcon,cret)
	implicit none
	save
c
	integer fid,mdim,nele,cret
	integer conn(*)
        integer fam(*)
        integer num(*)
  	integer typgeo,typent,typcon,mode,edfelee,switch
        character*(*) nom
        character*(*) maa
	logical inom,inum
        integer pnum,pnom
c
	if (inom) then
	  pnom = 1
	else
	  pnom = 0
        endif
c
	if (inum) then
	  pnum = 1
	else
	  pnum = 0
        endif
c
 	cret = edfelee(fid,maa,len(maa),mdim,conn,switch,
     &               nom,8*nele,pnom,
     &               num,pnum,fam,nele,typent,typgeo,
     &               typcon,mode)
c
	end
c
c
	subroutine efelel (fid,maa,mdim,conn,switch,nom,inom,
     &                   num,inum,fam,nele,typent,typgeo,
     &                   typcon,cret)
	implicit none
	save
c
	integer fid,mdim,pnum,pnom,nele,cret,switch
  	integer typgeo,typent,typcon,edfelel
	integer conn(*),fam(*),num(*)
        character*(*) nom,maa
	logical inom,inum
c
 	cret = edfelel(fid,maa,len(maa),mdim,conn,switch,
     &               nom,pnom,
     &               num,pnum,fam,nele,typent,typgeo,
     &               typcon)
c
	if (pnom .eq. 1) then
	  inom = .TRUE.
	else
	  inom = .FALSE.
        endif
c
	if (pnum .eq. 1) then
	  inum = .TRUE.
	else
	  inum = .FALSE.
        endif
c
	end
c
c
c
      subroutine efg2fc(fid,maa,nomgro,ind,ngro,ent,nent,
     &                  typent,typgeo,indgeo,ngeo,cret)
	implicit none
	save
c     
        integer          fid,cret,ngro,nent,typent,ngeo
        character*32     maa
        character *80    nomgro(*)
        integer          ind(*),indgeo(*),ent(*),typgeo(*)
        integer          edfg2fc
c
        cret = edfg2fc(fid,maa,len(maa),nomgro,80*ngro,ind,ngro,
     &                 ent,nent,typent,typgeo,indgeo,ngeo)
c
        end









