PORTNAME=	plasma-desktop
DISTVERSION=	6.8.4
PORTREVISION=	3
CATEGORIES=	x11 kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	SonicDE shell for desktop form factor
WWW=		https://github.com/Sonic-DE/sonic-desktop-interface

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-desktop-interface

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libcanberra.so:audio/libcanberra libicuuc.so:devel/icu \
		libkaccounts6.so:net-im/kaccounts-integration \
		libpackagekitqt6.so:ports-mgmt/packagekit-qt
RUN_DEPENDS=	noto-emoji>0:x11-fonts/noto-emoji \
		xdg-user-dir:devel/xdg-user-dirs

USES=		cmake gettext gl gnome kde:6 pkgconfig python qt:6 xorg
USE_GL=		gl opengl
USE_GNOME=	intltool
USE_KDE=	activities activities-stats attica bookmarks codecs \
		colorscheme completion config configwidgets coreaddons crash \
		dbusaddons doctools filemetadata globalaccel guiaddons i18n \
		iconthemes itemmodels itemviews jobwidgets kcmutils kio \
		libksysguard libplasma newstuff notifications notifyconfig \
		package plasma-workspace plasma5support runner service solid \
		sonnet svg widgetsaddons windowsystem xmlgui ecm:build \
		kirigami-addons:run kirigami2:run kpipewire:run \
		qqc2-desktop-style:run
USE_QT=		5compat base declarative svg
USE_XORG=	x11 xcb

OPTIONS_DEFINE=		SDL
OPTIONS_GROUP=		IM
IM_DESC=		Input Method Support
OPTIONS_GROUP_IM=	IBUS SCIM

IBUS_DESC=		Enable IBUS backend for input dialog
IBUS_LIB_DEPENDS=	libibus-1.0.so:textproc/ibus
IBUS_CMAKE_BOOL_OFF=	CMAKE_DISABLE_FIND_PACKAGE_IBus

SCIM_DESC=		Enable SCIM backend for input dialog
SCIM_LIB_DEPENDS=	libscim-1.0.so:textproc/scim
SCIM_CMAKE_BOOL_OFF=	CMAKE_DISABLE_FIND_PACKAGE_SCIM

SDL_DESC=		Enable gamecontroller System Settings module
SDL_USES=		sdl
SDL_USE=		sdl=sdl2
SDL_CMAKE_BOOL_OFF=	CMAKE_DISABLE_FIND_PACKAGE_SDL2

BUILD_DEPENDS+=	sonic-win:x11-wm/plasma6-kwin-x11
BUILD_DEPENDS+=	${LOCALBASE}/include/SonicKeyboardLayout/KeyboardLayoutIpc.h:x11-wm/plasma6-kwin-x11
LIB_DEPENDS+=	libSonicIpc.so:devel/sonic-frameworks-ipc \
		libSonicLogging.so:devel/sonic-frameworks-logging \
		libpolkit-qt6-core-1.so:sysutils/polkit-qt-1@qt6 \
		libudev.so:devel/libudev-devd libwacom.so:x11/libwacom \
		libxkbcommon.so:x11/libxkbcommon
USE_KDE+=	auth kded kscreenlocker
USE_QT+=	shadertools
USE_XORG+=	xcursor xi xkbfile
BUILD_DEPENDS+=	${LOCALBASE}/libdata/pkgconfig/xorg-server.pc:x11-servers/xorg-server
OPTIONS_DEFAULT+=	SDL
BUILD_DEPENDS+=	${LOCALBASE}/libdata/pkgconfig/xorg-libinput.pc:x11-drivers/xf86-input-libinput

RUN_DEPENDS+=	sonic-silver>=6.8.4:x11-themes/sonic-silver

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	105:sonic-stage-dirs 855:sonic-plist

sonic-stage-dirs:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . -type d > ${WRKDIR}/sonic.dirs
	@LC_ALL=C ${SORT} -o ${WRKDIR}/sonic.dirs ${WRKDIR}/sonic.dirs

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} > ${WRKDIR}/sonic.plist
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . -type d -empty > ${WRKDIR}/sonic.empty
	@LC_ALL=C ${SORT} -o ${WRKDIR}/sonic.empty ${WRKDIR}/sonic.empty
	@LC_ALL=C comm -13 ${WRKDIR}/sonic.dirs ${WRKDIR}/sonic.empty | \
		${SED} 's,^\./,@dir ,' >> ${WRKDIR}/sonic.plist
	@test -s ${WRKDIR}/sonic.plist
	@cat ${WRKDIR}/sonic.plist >> ${TMPPLIST}

.include <bsd.port.mk>
