AC_DEFUN([MED_CHECK_MESGERR],dnl
[

## Guess if we have to deactivate explicit error messages

AC_ARG_ENABLE([mesgerr],
               AC_HELP_STRING([--enable-mesgerr],
	                   [explicit error messages @<:@default=yes@:>@]),
	       [med_check_mesgerr=$enableval],
	       [med_check_mesgerr=yes])

if test "x$med_check_mesgerr" = "xyes"
then					     
    AC_DEFINE(MESGERR,[1],
                   [Displaying explicit error messages.])
    AC_MSG_NOTICE([Explicit error messages is activated.])

else
## In case user explicitly ask not to use mesgerr !
    med_check_mesgerr="no"
    AC_DEFINE(MESGERR,[0],
                   [Displaying explicit error messages.])
    AC_MSG_WARN([Explicit error messages are desactivated.])
fi
MESGERR="$med_check_mesgerr"
AC_SUBST(MESGERR)
])

