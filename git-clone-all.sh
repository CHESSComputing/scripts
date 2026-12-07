#!/bin/bash

odir=${CHESS_DIR:-$PWD}
echo "CHESS directory: $odir"
cd $odir

services="gotools Authz DataBookkeeping DataDiscovery DataManagement FOXDEN Frontend Kubernetes MLHub DataHub MetaData SpecScansService DOIService ELogService CalibrationService ClasseInfoService VoiceTemplateService"
for srv in $services
do
    echo
    echo "### clone $srv ..."
    git clone https://github.com/CHESSComputing/${srv}.git
done
