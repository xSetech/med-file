include $(top_srcdir)/config/automake.common

include $(srcdir)/htmllistfile.am

docdir = $(datadir)/doc/html

#doc_DATA = 
EXTRA_DIST = htmllistfile.am

#La règle suivante permet de générer la doc à inclure dans la distribution
#La documentation générée n'est pas versionnée.
#Le fichier $(srcdir)/htmllistfile.am est également généré,
#il contient la liste les fichier à installer et est inclus dans ce Makefile.am
#Seul le distributeur et les developpeurs ont besoin de l'outil doxygen
html-local: $(builddir)/../dox/Doxyfile.cfg
	echo "Running doxygen in directory: "`pwd`; \
	doxygen $< ; \
	echo "Generate $(srcdir)/htmllistfile.am" ; \
	echo "htmllistfile= \\" > $(builddir)/htmllistfile.am.tmp ; \
	find . \( -name "*.html" -o -name "*.jpg" -o -name "*.gif" -o -name "*.png" -o -name "*.map" -o -name "*.css" -o -name "*.dot" \) -exec echo {}\\ \; | @SED@ '$$s,^\(.*\)\\$$,\1,g' >> $(builddir)/htmllistfile.am.tmp
	diff $(builddir)/htmllistfile.am.tmp $(srcdir)/htmllistfile.am || @CP@ $(builddir)/htmllistfile.am.tmp $(srcdir)/htmllistfile.am

install-data-local: $(htmllistfile)
	test -z "$(DESTDIR)$(docdir)" || $(MKDIR_P) "$(DESTDIR)$(docdir)"
	for i in $(htmllistfile) ; do \
	  $(INSTALL_DATA) \
	     `test -f $$i || echo $(srcdir)/`$$i \
	     $(DESTDIR)$(docdir) ; \
	done

uninstall-local: $(htmllistfile)
	rm -rf $(DESTDIR)$(docdir); 

.PHONY: htmlclean

htmlclean:
	rm -f *.html *.jpg *.gif *.png *.map *.css *.md5 *.dot htmllistfile.am.tmp

maintainer-clean-local: htmlclean
	rm $(srcdir)/htmllistfile.am && touch $(srcdir)/htmllistfile.am

dist-hook: $(htmllistfile)
	for i in $(htmllistfile) ; do \
	   $(INSTALL_DATA) \
	     `test -f $$i || echo $(srcdir)/`$$i \
	      $(distdir) ; \
	done

