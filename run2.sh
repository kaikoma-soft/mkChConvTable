#!/bin/sh

#
#  BS slot 補正のため、必ず recpt1 で実行する。
#
DRV="pt1_drv"
#DRV="px4_drv"

if [ -d "/dev/dvb/adapter0" ]
then
    sudo modprobe -r earth_pt1
    sudo modprobe $DRV
    sleep 1
    DVB="true"
fi

n=`ls -1 Json/*.json | wc -l`
if [ $n -gt 0 ]
then
    JSON="Json/[BC]*.json"
else
    JSON="$HOME/raspirec/json/[BC]*.json"
fi

ruby mkChConvTable.rb --scan -d Output $JSON

if [ "$DVB" = "true" ] 
then
    sudo modprobe -r $DRV
    sudo modprobe earth_pt1
fi
    


