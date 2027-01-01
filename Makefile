# SPDX-License-Identifier: GPL-2.0
vendor := $(src)

# Lineage inline build (no Kleaf build config): soc-repo's dt-bindings, from
# the KCONFIG_EXT_PREFIX tree, and symbols (-@) so the overlays can be
# merged. Exported so they reach every subdirectory.
ifneq ($(KCONFIG_EXT_PREFIX),)
export DTC_INCLUDE += $(abspath $(srctree)/$(KCONFIG_EXT_PREFIX)include)
export DTC_FLAGS += -@
endif

ifneq "$(wildcard $(vendor)/qcom)" ""
ifneq ($(KCONFIG_EXT_PREFIX),)
	subdir-y += qcom
endif
endif

#OPLUS_DTS_OVERLAY start
subdir-y += oplus
#OPLUS_DTS_OVERLAY end

ifneq ($(KCONFIG_EXT_PREFIX),)
ifneq "$(wildcard $(vendor)/techpack)" ""
	subdir-y += techpack
endif
endif
