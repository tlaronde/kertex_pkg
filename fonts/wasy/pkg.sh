#
# This is a strictly POSIX 1003.2 shell (Bourne shell) script 
# for the addition of Rolan Waldi's fonts 
# to the TeX kernel system: kerTeX.
#
# No shebang, since there is a bootstrapping problem: this script has
# to run on whatever host the kerTeX system runs on.
# It has to be invoked with whatever Bourne shell like interpreter is
# present on the host.
#
# C) 2026
#   Thierry Laronde <tlaronde@polynum.com>
# $Id: pkg.sh,v 1.11 2024/01/21 14:16:47 tlaronde Exp $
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
# We will generate the gf, tfm and pk version instead of copying.
#
pkg_get

pkg_log ""
pkg_log "0. Creating the hierarchy and putting non generated files."
pkg_log ""
# Others are created getting.
#
for subdir in gf pk tfm; do
	mkdir $TMPDIR/lib/$PKG_NAME/$subdir
done

pkg_log ""
pkg_log "1. Generating the gf and tfm with METAFONT"
pkg_log ""

KERTEXINPUTS="$TMPDIR/lib/$PKG_NAME;KERTEXSYS"
KERTEXFONTS="$TMPDIR/lib/$PKG_NAME;KERTEXSYS"
export KERTEXINPUTS
export KERTEXFONTS

cd $TMPDIR/lib/$PKG_NAME/gf

for size in 5 6 7 8 9 10; do
	$KERTEX_BINDIR/mf "\\mode=localfont; scrollmode; input wasy$size"
	$KERTEX_BINDIR/mf "\\relax; mode_def adhoc = mode_param(pixels_per_inch,1200); mode_param(proofing, 0); enddef; mode=adhoc; scrollmode; input wasy$size;"
done

for variant in b10 sl10; do
	$KERTEX_BINDIR/mf "\\mode=localfont; scrollmode; input wasy$variant"
	$KERTEX_BINDIR/mf "\\relax; mode_def adhoc = mode_param(pixels_per_inch,1200); mode_param(proofing, 0); enddef; mode=adhoc; scrollmode; input wasy$variant;"
done

mv *.tfm $TMPDIR/lib/$PKG_NAME/tfm

pkg_log ""
pkg_log "2. Generating the pk versions."
pkg_log ""

for file in *.*gf; do
	$KERTEX_BINDIR/gftopk $file
	rm $file
done
mv *.*pk $TMPDIR/lib/$PKG_NAME/pk

#
# Cleaning.
#
rm *.log

#===== CUSTOM PROCESSING FINISHED
#
# Time to do whether the build or the install.
#
pkg_do_action

# not reached
exit 0

# Since we have exited above, no need to comment out the CID.

BEGIN_CID
NAME: fonts/wasy
DESCRIPTION: Roland Waldi's fonts
AUTHOR: Roland Waldi
VERSION: 2.5
LICENCE: Public Domain
KERTEX_VERSION: 0.99.27.0
KXPATH:
	fonts wasy
SOURCES:
	LCD HOME/doc 
	GET /fonts/wasy/README
	GET WASYFONT.2
	GET WASYFONT.tex
	GET wasydoc.pdf
	GET wasydoc.tex
	LCD HOME/mf 
	GET /fonts/wasy/ /\.mf$/
END:
END_CID
