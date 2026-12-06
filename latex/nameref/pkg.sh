#
# This is a strictly POSIX 1003.2 shell (Bourne shell) script 
# automatically generated to add the LaTeX contrib: nameref
# to kerTeX.
#
# No shebang, since there is a bootstrapping problem: this script has
# to run on whatever host the kerTeX system runs on.
# It has to be invoked with whatever Bourne shell like interpreter is
# present on the host.
#
# C) 2026 Thierry Laronde <tlaronde@polynum.com>
# All rights reserved and absolutely no warranty! Use at your own 
# risks.
#

# Needed post action (build, apply, remove) routines.
#
pkg_post_build()
{
	return 0 # bash errors on empty function...
}

pkg_post_apply()
{
	return 0 # bash errors on empty function...
}

pkg_post_remove()
{
	return 0 # bash errors on empty function...
}

#==================== AUTOMATIC PROCESSING
# First include the pecularities of the TeX kernel system host.
#
. which_kertex >&2

# Then we now how to find the library that defines routines and does
# some checks, argument processing and initializations. See the file
# directly for explanations.
#
. $KERTEX_BINDIR/lib/pkglib.sh

#==================== CUSTOM PROCESSING: we are in TMPDIR
#
#
pkg_get

#===== Proceeding
#
# unzip
cd $TMPDIR/lib/$PKG_NAME/.. 
$PKG_UNZIP nameref.zip
rm nameref.zip
cd $TMPDIR/lib/$PKG_NAME/
pkg_lstree | sed '/\.ins$/!d' | while read file; do
	$KERTEX_BINDIR/latex $file
done

# The path will be added by KXPATH. So we let files here.

#===== CUSTOM PROCESSING FINISHED
#
# Time to do whether the build or the install.
#
pkg_do_action

# not reached
exit 0

# Since we have exited above, no need to comment out the CID.

BEGIN_CID
NAME: latex/nameref
AUTHOR: 1995-1999 Sebastian Rahtz
	2000 Sebastian Rahtz, Heiko Oberdiek
	2001-2012 Heiko Oberdiek
	2016-2019 Oberdiek Package Support Group
	2019-2026 The LaTeX3 Project	
DESCRIPTION: Defines a \nameref command, that makes reference to an
object by its name (e.g., the title of a section or chapter). The
package works well with hyperref. 
VERSION: 2.60 2026-11-03
LICENCE: The LaTeX Project Public License 1.3
KERTEX_VERSION: 0.99.27.00
KXPATH:
	latex nameref
SOURCES:
	LCD HOME/..
	GET /macros/latex/contrib/nameref.zip
END:
END_CID
