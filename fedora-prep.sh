#!/usr/bin/bash

git checkout master
git pull --rebase upstream master
git push

git checkout fedora-source
git rebase -i master

# remove what we ship
rm -rf cups/libs freetype ijs jbig2dec jpeg lcms2* libpng openjpeg tiff windows zlib
git rm -rf cups/libs freetype ijs jbig2dec jpeg lcms2* libpng openjpeg tiff windows zlib

git commit -m "Remove Fedora-shipped sources"
git push
