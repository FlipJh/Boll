#!/bin/bash

#ANSI-färgkoder! - ex.:  ${GREEN}
RED='\033[1;31m'
GREEN='\033[1;32m'
CYAN='\033[1;36m'
PURPLE='\033[1;35m'
ORANGE='\033[1;38;5;208m'
NC='\033[0m'   # No Color – återställ

echo -e "${ORANGE}Skriver aktuell katalog...${PURPLE}"
pwd
ls -la
