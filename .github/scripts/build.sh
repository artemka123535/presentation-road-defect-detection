#!/bin/bash -e

export LC_ALL=ru_RU.UTF-8
export LANG=ru_RU.UTF-8
export LANGUAGE=ru_RU.UTF-8
export PATH=$(pwd)/alpha-tessera-base/bin:$(pwd)/plantuml:$PATH

pushd /etc/ImageMagick-* > /dev/null
sudo sed -i -e s:'</policymap>':"  <policy domain="\""coder"\"" rights="\""read | write"\"" pattern="\""EPS"\"" />\n  <policy domain="\""coder"\"" rights="\""read | write"\"" pattern="\""PDF"\"" />\n</policymap>": policy.xml
popd > /dev/null

alpha-tessera-base pres presentation01.pres
