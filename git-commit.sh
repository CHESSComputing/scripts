#!/bin/bash

if [ "$#" -ne 1  ]; then
    echo "Usage: git-commit.sh <msg>"
    exit 1
fi
msg=$1
odir=${CHESS_DIR:-$PWD}
echo "CHESS directory: $odir"
cd $odir

# processes
services="Authz MetaData UserMetaData DataDiscovery DataManagement DataBookkeeping Frontend SyncService SpecScansService MLHub DataHub DOIService ELogService CalibrationService ClasseInfoService VoiceTemplateService gotools"
for srv in $services
do
    echo
    echo "### visit $srv service..."
    echo "--- git commit -m \"$msg\" -a"
    cd $srv
    git commit -m "$msg" -a
    cd - 2>&1 1>& /dev/null
done
