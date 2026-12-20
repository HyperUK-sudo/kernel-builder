#!/bin/bash
#
# HyperKSU

export maindir="$(pwd)"
export outside="${maindir}/.."
source "${outside}/$1env"

curl -LSs "https://raw.githubusercontent.com/HyperUK-sudo/KernelSU/master/kernel/setup.sh" | bash -s master
git add . && git commit -am "drivers: KernelSU"
KSU_git_ver=$(cd KernelSU && git rev-list --count HEAD)
KSU_ver=$KSU_git_ver

sed -i "s/\(CONFIG_LOCALVERSION=\)\(.*\)/\1\"-${kernel_name}-HyperKSU\"/" "${defconfig_file}"

echo "$(grep 'CONFIG_LOCALVERSION=' ${defconfig_file})"

echo -e " \nincludes HyperKSU, ver ${KSU_ver}" >> banner_append
echo -e " \nincludes SuSFS v2.4.0" >> banner_append

