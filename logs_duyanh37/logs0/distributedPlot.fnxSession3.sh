#!/bin/ksh


# generated at: Thu Dec 17 21:56:37 2026
# 
unset CDS_W3264_LIBPATH
unset CDS_MPS_SESSION
unset W3264_USER_PATH
unset W3264_USER_LIBPATH
unset OS_ID
unset REL_VERSION

LOGDIR="/ubc/ece/home/ugrads/d/duyanh37/ELEC_401_Project/logs_duyanh37/logs0/"
OUTPUTLOG="/ubc/ece/home/ugrads/d/duyanh37/ELEC_401_Project/logs_duyanh37/logs0/distributedPlot.fnxSession3.log"
export CDSHOME="/CMC/tools/cadence/IC23.10.140_lnx86"

env >$LOGDIR/distributedPlot.fnxSession3.env.log 2>/dev/null
BLDVER="`$CDSHOME/bin/srrversion -build 2>/dev/null `"

#
if [ -z "$DISPLAY" ]; then
    export DISPLAY=10.93.38.20:381.0
fi

#

if [ "$BLDVER" =  "" ]; then
    echo "[`date`] Error: target machine (`hostname`) cannot run ViVA. Probably wrong system.">$LOGDIR/distributedPlot.fnxSession3.err
    sync $LOGDIR/distributedPlot.fnxSession3.err
    exit 1
fi
#
$CDSHOME/bin/srrversion -sysinfo >>$LOGDIR/distributedPlot.fnxSession3.env.log 2>/dev/null
$CDSHOME/bin/srrversion -envinfo >>$LOGDIR/distributedPlot.fnxSession3.env.log 2>/dev/null
#
# Check for X11 connectivity....
ERR="`srrversion -x11`"
if [ "$ERR" != "OK" ]; then
    echo "[`date`] Error: $ERR.">$LOGDIR/distributedPlot.fnxSession3.err
    exit 1
fi
# 
# 
export CDN_VIVA_SERVICE_LINGER_TIME=60
export CDN_VIVA_SERVICE_SEND_JSON_GRPC=1
# 
CMD="$CDSHOME/bin/viva  -brokerAddress ssh-soc.ece.ubc.ca:35457 -tag 0645bbcc917a38a180eda7ded60b358b -axlsession fnxSession3 -libCellView ELEC_401_OpAmp:pmos_sweep:maestro -adeService distributedPlot -noautostart  -distributedPlot 1 -log /ubc/ece/home/ugrads/d/duyanh37/ELEC_401_Project/logs_duyanh37/logs0/distributedPlot.0.log -no-ciw -nocdsinit -viva-service 000143E78B008E70EF2803E3E662FC18BC4D71EAD85DCF31D2257DA19F429F28CF2239FED24DC437867E66E3A12FFC06BC4D66E38F1FFC06BC4D0DC7321A4103D76900001DFF"


WORK_DIR=/ubc/ece/home/ugrads/d/duyanh37/ELEC_401_Project
if [ -d $WORK_DIR ]; then
    cd $WORK_DIR
    $CMD &
    PID=$!
    wait $PID
fi


