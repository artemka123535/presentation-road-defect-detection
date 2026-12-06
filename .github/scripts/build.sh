#!/bin/bash -e

pushd /etc/ImageMagick-* > /dev/null
sudo sed -i -e s:'</policymap>':"  <policy domain="\""coder"\"" rights="\""read | write"\"" pattern="\""EPS"\"" />\n  <policy domain="\""coder"\"" rights="\""read | write"\"" pattern="\""PDF"\"" />\n</policymap>": policy.xml
popd > /dev/null

if [ ! -r presentation01.pres ]; then
    alpha-tessera-base pres presentation01.pres.ex
    exit 0
fi

alpha-tessera-base pres presentation01.pres
