#!/bin/bash

odir=${CHESS_DIR:-$PWD}
echo "CHESS directory: $odir"
cd $odir

# processes
services="Authz MetaData UserMetaData DataDiscovery DataManagement DataBookkeeping Frontend SyncService SpecScansService MLHub DataHub DOIService ELogService CalibrationService ClasseInfoService VoiceTemplateService gotools"
for srv in $services
do
    echo
    echo "### visit $srv service..."
    cd $srv
    git status --short --untracked-files=no
    cd - 2>&1 1>& /dev/null
done
