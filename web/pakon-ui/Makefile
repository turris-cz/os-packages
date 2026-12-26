#
# Copyright (C) 2026 CZ.NIC z.s.p.o. (https://www.nic.cz/)
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=pakon-ui
PKG_VERSION:=1.0.0
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://gitlab.nic.cz/api/v4/projects/turris%2Fpakon-ui/packages/generic/pakon-ui/$(PKG_VERSION)/
# TODO: replace with the sha256 of the released tarball before merging
PKG_HASH:=skip

PKG_MAINTAINER:=CZ.NIC <packaging@turris.cz>
PKG_LICENSE:=GPL-3.0-only
PKG_LICENSE_FILES:=LICENSE

include $(INCLUDE_DIR)/package.mk

define Package/pakon-ui
  SECTION:=web
  CATEGORY:=Web
  TITLE:=Web interface for Pakon
  DEPENDS:=+lighttpd +lighttpd-mod-deflate +lighttpd-mod-expire +lighttpd-mod-setenv
  URL:=https://gitlab.nic.cz/turris/pakon-ui
  PKGARCH:=all
endef

define Package/pakon-ui/description
  Web interface for Pakon, the network traffic monitor. The API, login and
  the /pakon/ URL are provided by the pakon package.
endef

Build/Compile:=:

define Package/pakon-ui/install
	$(INSTALL_DIR) $(1)/www/pakon-ui
	$(CP) $(PKG_BUILD_DIR)/www/* $(1)/www/pakon-ui/

	$(INSTALL_DIR) $(1)/etc/lighttpd/conf.d
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/lighttpd-pakon-ui.conf $(1)/etc/lighttpd/conf.d/80-pakon-ui.conf
endef

define Package/pakon-ui/postinst
#!/bin/sh
[ -n "$$IPKG_INSTROOT" ] || /etc/init.d/lighttpd restart 2>/dev/null
endef

define Package/pakon-ui/postrm
#!/bin/sh
[ -n "$$IPKG_INSTROOT" ] || /etc/init.d/lighttpd restart 2>/dev/null
endef

$(eval $(call BuildPackage,pakon-ui))
