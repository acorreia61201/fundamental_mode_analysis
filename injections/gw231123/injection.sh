#!/usr/bin/env bash

FILE=$1
FILENAME=${FILE%.*}
pycbc_create_injections --verbose --config-files $FILE --output-file $FILENAME.hdf --variable-params-section variable_params \
                        --static-params-section static_params --ninjections 1 --force
