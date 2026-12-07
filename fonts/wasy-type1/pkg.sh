#
# This is a strictly POSIX 1003.2 shell (Bourne shell) script
# adding the type1 version of Roland Waldi's wasy fonts to the TeX
# Kernel system: kerTeX.
#
# No shebang, since there is a bootstrapping problem: this script has
# to run on whatever host the kerTeX system runs on.
# It has to be invoked with whatever Bourne shell like interpreter is
# present on the host.
#
# (C) 2026
#   Thierry Laronde <tlaronde@polynum.com>
# All rights reserved and absolutely no warranty! Use at your own
# risks.
#

# Needed post action (build, apply, remove) routines.
#
pkg_post_build()
{
	return 0 # 
}

pkg_post_apply()
{
	pkg_log
	pkg_log "The rsfs font has a separate package."
	pkg_log
}

pkg_post_remove()
{
	return 0 #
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

$PKG_UNZIP wasy-type1.zip
cd wasy-type1
mv README $TMPDIR/lib/$PKG_NAME
mkdir $TMPDIR/lib/$PKG_NAME/afm/
mv afm/* $TMPDIR/lib/$PKG_NAME/afm/
mkdir $TMPDIR/lib/$PKG_NAME/pfb/
mv type1/* $TMPDIR/lib/$PKG_NAME/pfb/

# dvips/ subdir not created.
#
mkdir $TMPDIR/lib/dvips
mv map/*.map $TMPDIR/lib/dvips

#===== CUSTOM PROCESSING FINISHED
#
# Time to do whether the build or the install.
#
pkg_do_action

# not reached
exit 0

# Since we have exited above, no need to comment out the CID.

BEGIN_CID
NAME: fonts/wasy-type1
VERSION: 001.002 2020-01-24
LICENCE: Public Domain
AUTHOR: 1990-2020 Roland Waldi
	1998 Taco Hoekwater
	2019-2020 Michael Sharpe
KERTEX_VERSION: 0.99.27.00
DESCRIPTION:
Type1 version of Roland Waldi's wasy fonts
DVIPS:
p +wasy.map
SOURCES:
	GET /fonts/wasy-type1.zip
END:
END_CID
