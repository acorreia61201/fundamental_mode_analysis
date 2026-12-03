#!/usr/bin/env bash

for FILE in injection_*; do
FILENAME=${FILE%.*}
pycbc_create_injections --verbose --config-files $FILE --output-file $FILENAME.hdf --variable-params-section variable_params \
                        --static-params-section static_params --ninjections 1 --force
done
