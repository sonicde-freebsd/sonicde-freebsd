PORTNAME=	kwin-x11
DISTVERSION=	6.8.4
PORTREVISION=	2
CATEGORIES=	x11-wm kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Easy to use, but flexible, X Window Manager
WWW=		https://github.com/Sonic-DE/sonic-win

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-win

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

BUILD_DEPENDS=	${LOCALBASE}/include/linux/input.h:devel/evdev-proto \
		hwdata>0:misc/hwdata
LIB_DEPENDS=	libdisplay-info.so:sysutils/libdisplay-info \
		libdrm.so:graphics/libdrm libepoxy.so:graphics/libepoxy \
		libfontconfig.so:x11-fonts/fontconfig \
		libfreetype.so:print/freetype2 liblcms2.so:graphics/lcms2 \
		libpipewire-0.3.so:multimedia/pipewire \
		libqaccessibilityclient-qt6.so:accessibility/libqaccessibilityclient \
		libudev.so:devel/libudev-devd \
		libxcb-cursor.so:x11/xcb-util-cursor \
		libxcb-icccm.so:x11/xcb-util-wm \
		libxcb-keysyms.so:x11/xcb-util-keysyms \
		libxkbcommon.so:x11/libxkbcommon
RUN_DEPENDS=	hwdata>0:misc/hwdata

USES=		cmake gettext gl kde:6 pkgconfig python qt:6 shebangfix xorg
USE_GL=		egl gbm gl opengl
USE_KDE=	auth colorscheme config configwidgets coreaddons crash \
		dbusaddons decoration globalaccel globalacceld guiaddons i18n \
		idletime kcmutils kdeclarative knighttime kscreenlocker \
		libplasma newstuff notifications package runner service svg \
		widgetsaddons windowsystem xmlgui ecm:build aurorae
USE_QT=		base declarative sensors tools
USE_XORG=	ice sm x11 xcb xext xi

BINARY_ALIAS=	python3=${PYTHON_CMD}
SHEBANG_FILES=	src/plugins/strip-effect-metadata.py

LIB_DEPENDS+=	libSonicIpc.so:devel/sonic-frameworks-ipc \
		libSonicLogging.so:devel/sonic-frameworks-logging \
		libcanberra.so:audio/libcanberra
USE_QT+=	svg
USE_KDE+=	activities
BUILD_DEPENDS+=	sonic-silver>=6.8.4:x11-themes/sonic-silver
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
