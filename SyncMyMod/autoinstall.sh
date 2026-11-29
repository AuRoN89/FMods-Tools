#!/bin/sh
#####################################################################################################################################################################
#                                                                   Installation Script for FMods Tools                                                             #
#####################################################################################################################################################################
#                                                                                                                                                                   #
#                                                                                                                                                                   #
#                 AAA                                TTTTTTTTTTTTTTTTTTTTTTTEEEEEEEEEEEEEEEEEEEEEE               AAA               MMMMMMMM               MMMMMMMM  #
#                A:::A                               T:::::::::::::::::::::TE::::::::::::::::::::E              A:::A              M:::::::M             M:::::::M  #
#               A:::::A                              T:::::::::::::::::::::TE::::::::::::::::::::E             A:::::A             M::::::::M           M::::::::M  #
#              A:::::::A                             T:::::TT:::::::TT:::::TEE::::::EEEEEEEEE::::E            A:::::::A            M:::::::::M         M:::::::::M  #
#             A:::::::::A                            TTTTTT  T:::::T  TTTTTT  E:::::E       EEEEEE           A:::::::::A           M::::::::::M       M::::::::::M  #
#            A:::::A:::::A                                   T:::::T          E:::::E                       A:::::A:::::A          M:::::::::::M     M:::::::::::M  #
#           A:::::A A:::::A                                  T:::::T          E::::::EEEEEEEEEE            A:::::A A:::::A         M:::::::M::::M   M::::M:::::::M  #
#          A:::::A   A:::::A         ---------------         T:::::T          E:::::::::::::::E           A:::::A   A:::::A        M::::::M M::::M M::::M M::::::M  #
#         A:::::A     A:::::A        -:::::::::::::-         T:::::T          E:::::::::::::::E          A:::::A     A:::::A       M::::::M  M::::M::::M  M::::::M  #
#        A:::::AAAAAAAAA:::::A       ---------------         T:::::T          E::::::EEEEEEEEEE         A:::::AAAAAAAAA:::::A      M::::::M   M:::::::M   M::::::M  #
#       A:::::::::::::::::::::A                              T:::::T          E:::::E                  A:::::::::::::::::::::A     M::::::M    M:::::M    M::::::M  #
#      A:::::AAAAAAAAAAAAA:::::A                             T:::::T          E:::::E       EEEEEE    A:::::AAAAAAAAAAAAA:::::A    M::::::M     MMMMM     M::::::M  #
#     A:::::A             A:::::A                          TT:::::::TT      EE::::::EEEEEEEE:::::E   A:::::A             A:::::A   M::::::M               M::::::M  #
#    A:::::A               A:::::A                         T:::::::::T      E::::::::::::::::::::E  A:::::A               A:::::A  M::::::M               M::::::M  #
#   A:::::A                 A:::::A                        T:::::::::T      E::::::::::::::::::::E A:::::A                 A:::::A M::::::M               M::::::M  #
#  AAAAAAA                   AAAAAAA                       TTTTTTTTTTT      EEEEEEEEEEEEEEEEEEEEEEAAAAAAA                   AAAAAAAMMMMMMMM               MMMMMMMM  #
#                                                                                                                                                                   #
#####################################################################################################################################################################

# Mod Name      : FMods Tools
# Author        : Au{R}oN | A-TEAM | www.fmods.net
# Creation date : 2017-12-13
# Version       : 3.5
# Update date   : 2026-11-26
# Update notes  : Added shared libSDL3input lib

#########################################################################################################################################################
#                                                                 Environment variables                                                                 #
#########################################################################################################################################################

PATH=/fs/rwdata/dev:$PATH

# Mod Name and Version
FANCYNAME="FMods Tools"
VERSION="3.5"

# Developer Name
AUTHOR="Au{R}oN (A-TEAM) - www.fmods.net"

FILES_DIR="/fs/usb0/SyncMyMod/files"
BIN_DIR="${FILES_DIR}/bin"
LIB_DIR="${FILES_DIR}/lib"
SHELL_DIR="${FILES_DIR}/shell"

DISPLAY=/fs/tmpfs/status

RWDATA_DIR=/fs/rwdata/dev
RWDATA_APPS_DIR=/fs/rwdata/fmods/apps
RWDATA_MODS_DIR=/fs/rwdata/fmods/mods

# Entry String
MODNAME="FMODS_TOOLS_3.5"

# Universal (without F for backward compatibility reasons)
MODS_TOOLS="MODS_TOOLS"

#########################################################################################################################################################
#                                                                       Functions                                                                       #
#########################################################################################################################################################

output() {
    echo "${1}" > $DISPLAY
    sleep "${2}"
}

progress() {
    echo "PROGRESS ${1}" > $DISPLAY
}

installationTerminated() {
    while [ -e /fs/usb0 ]; do
        sleep 1
    done

    output "REBOOT" 3
    exit 0
}

#########################################################################################################################################################
#                                                                Launch Installer Utility                                                               #
#########################################################################################################################################################

# Copy FMods Installer Utility to /tmp
cp ${BIN_DIR}/instutility /tmp
chmod +x /tmp/instutility

# Launch FMods Installer Utility
/tmp/instutility &
sleep 3

output "DEV ${FANCYNAME} v${VERSION} - Developed by ${AUTHOR}" 2

#########################################################################################################################################################
#                                                          Check if FMods Tools are installed                                                           #
#########################################################################################################################################################

progress 5
output "Checking if FMods Tools are already installed..." 2

if grep -q "${MODS_TOOLS}" /fs/rwdata/dev/mods_tools.txt; then
    output "FMods Tools detected. Preparing for update..." 2
    # For Future Stuff
else
    output "FMods Tools not detected. Preparing for new installation..." 2
    # For Future Stuff
fi

#########################################################################################################################################################
#                                                                    Copying new files                                                                  #
#########################################################################################################################################################

progress 15
mkdir -p ${RWDATA_DIR}
mkdir -p ${RWDATA_APPS_DIR}
mkdir -p ${RWDATA_MODS_DIR}
output "Creating folders inside rwdata partition..." 2

progress 25
cp ${BIN_DIR}/instutility ${RWDATA_DIR}
output "Copying instutility binary..." 1

progress 35
cp ${BIN_DIR}/utserviceutility ${RWDATA_DIR}
output "Copying utserviceutility binary..." 1

progress 37
cp ${BIN_DIR}/srcvirtutility ${RWDATA_DIR}
output "Copying srcvirtutility binary..." 1

progress 40
cp ${BIN_DIR}/my-hid ${RWDATA_DIR}
cp ${LIB_DIR}/devh-usb.so ${RWDATA_DIR} # TODO: Not the best path, but it's ok for now :)... will be fixed in future versions
output "Copying HID bin and libs..." 1

progress 42
cp ${BIN_DIR}/patch ${RWDATA_DIR}
output "Copying patch binary..." 1

progress 45
cp ${BIN_DIR}/jq ${RWDATA_DIR}
output "Copying jq binary..." 1

progress 50
cp ${SHELL_DIR}/remount_rw.sh ${RWDATA_DIR}
output "Copying remount_rw.sh script..." 1

progress 55
cp ${SHELL_DIR}/remount_ro.sh ${RWDATA_DIR}
output "Copying remount_ro.sh script..." 1

progress 57
chmod +x ${RWDATA_DIR}/*
output "Setting executing permissions..." 1

#########################################################################################################################################################
#                                                                    Remount FS as RW                                                                   #
#########################################################################################################################################################

progress 60
remount_rw.sh
output "Setting RW permissions to FS..." 1

progress 63
mkdir -p /fs/mp/apps/fmods
mkdir -p /fs/mp/scripts/fmods
output "Creating FMods folders in OS partition..." 1

progress 65
cp ${SHELL_DIR}/launch_fmodslauncher.sh /fs/mp/scripts/launch
output "Copying launch_fmodslauncher.sh script..." 1

progress 70
chmod +x /fs/mp/scripts/launch/launch_fmodslauncher.sh
output "Setting executing permissions..." 1

progress 75
output "Checking if launch_fmodslauncher.sh script exists..." 2

progress 80
cp ${LIB_DIR}/libSDL3input.so.1 /fs/mp/lib
chmod +x /fs/mp/lib/libSDL3input.so.1
output "Copying custom SDL3 lib..." 1

# Checking if startup_gf entry exists (prevent multiple script entries when updating FMods Tools)
if ! grep -q "/fs/mp/scripts/launch/launch_fmodslauncher.sh &" /fs/mp/scripts/startup_gf.sh; then
    progress 83
    output "Script not detected. Adding it..." 1
    echo "/fs/mp/scripts/launch/launch_fmodslauncher.sh &" >> /fs/mp/scripts/startup_gf.sh
fi

progress 85
cp ${BIN_DIR}/qml2shell /fs/mp/apps/fmods
chmod +x /fs/mp/apps/fmods/qml2shell
output "Copying qml2shell binary..." 1

#########################################################################################################################################################
#                                                                     Add mod entry                                                                     #
#########################################################################################################################################################

output "Adding new FMods Tools entry..." 1
echo ${MODNAME} > /fs/rwdata/dev/mods_tools.txt

#########################################################################################################################################################
#                                                                   Remount FS as RO                                                                    #
#########################################################################################################################################################

progress 90
remount_ro.sh
sync
sync
sync
output "Setting RO permissions to FS..." 1

#########################################################################################################################################################
#                                                           Display success image and reboot                                                            #
#########################################################################################################################################################

progress 100
output "FMods Tools v${VERSION} installation completed. Please remove the USB stick to reboot." 1
installationTerminated
