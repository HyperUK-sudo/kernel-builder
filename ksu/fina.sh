#!/bin/bash
#
# FinaSU

export maindir="$(pwd)"
export outside="${maindir}/.."
source "${outside}/$1env"
echo 'CONFIG_KPROBES=y' >> "${defconfig_file}"
echo 'CONFIG_KALLSYMS=y' >> "${defconfig_file}"
echo 'CONFIG_KALLSYMS_ALL=y' >> "${defconfig_file}"

curl -LSs "https://raw.githubusercontent.com/LyraVoid/FinaSU/master/kernel/setup.sh" | bash -s master
git add . && git commit -am "drivers: KernelSU"
KSU_git_ver=$(cd KernelSU && git rev-list --count HEAD)
KSU_ver=$KSU_git_ver

sed -i "s/\(CONFIG_LOCALVERSION=\)\(.*\)/\1\"-${kernel_name}-FinaSU\"/" "${defconfig_file}"

echo "$(grep 'CONFIG_LOCALVERSION=' ${defconfig_file})"

echo -e " \nincludes FinaSU, ver ${KSU_ver}" >> banner_append
echo -e " \nincludes SuSFS v2.4.0" >> banner_append

