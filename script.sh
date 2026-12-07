#!/bin/bash

#ANSI-färgkoder!
RED='\033[1;31m'
GREEN='\033[1;32m'
CYAN='\033[1;36m'
PURPLE='\033[1;35m'
ORANGE='\033[1;38;5;208m'
NC='\033[0m'   # No Color – återställ

#Header
echo -e "${CYAN}=========================="
echo -e "+------------------------+"
echo -e "+------- ${RED}NEO-flat${CYAN} -------+"
echo -e "+------- ${PURPLE}:Binrae:${CYAN} -------+"
echo -e "+------------------------+"
echo -e "==========================${NC}"
echo ""

#Output
echo -e "${ORANGE}[---${RED}R${ORANGE}andom.${RED}A${ORANGE}ccess.${RED}M${ORANGE}emory---]${NC}"
lshw -short -C memory | grep "/0/1/" | awk '{$1=$2=""; print "slot " NR ":" $0}'
echo ""
echo -e "${ORANGE}[---${RED}G${ORANGE}raphics.${RED}P${ORANGE}rocessing.${RED}U${ORANGE}nit---]${NC}"
lshw -C display | grep -E "^ *(product|version|clock):" | sed -e 's/^ *//' -e 's/product/model/' -e 's/clock/clockrate/'
echo ""
echo -e "${ORANGE}[---${RED}C${ORANGE}entral.${RED}P${ORANGE}rocessing.${RED}U${ORANGE}nit---]${NC}"
lshw -C cpu | grep -E "^ *(product|version|clock):" | sed -e 's/^ *//' -e 's/product/model/' -e 's/size/clockrate/'