PORTNAME=	plasma-workspace
DISTVERSION=	6.8.4
PORTREVISION=	2
CATEGORIES=	x11 kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Various components for Plasma-based environment
WWW=		https://github.com/Sonic-DE/sonic-workspace

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-workspace

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libcanberra.so:audio/libcanberra \
		libfontconfig.so:x11-fonts/fontconfig \
		libfreetype.so:print/freetype2 libicui18n.so:devel/icu \
		libpipewire-0.3.so:multimedia/pipewire \
		libqalculate.so:math/libqalculate \
		libudev.so:devel/libudev-devd \
		libxcb-image.so:x11/xcb-util-image libxcb-util.so:x11/xcb-util \
		libxkbcommon.so:x11/libxkbcommon libQCoro6Core.so:devel/qcoro
RUN_DEPENDS=	accountsservice>0:sysutils/accountsservice \
		kio-extras>=24.12.3:devel/kio-extras \
		kio-fuse>=5.1.0_1:filesystems/kio-fuse \
		oxygen-icons>=0:x11-themes/oxygen-icons
USES=		cmake desktop-file-utils gettext gl kde:6 pkgconfig python \
		qt:6 shebangfix xorg
USE_GL=		gl opengl
USE_KDE=	activities activities-stats archive attica auth bookmarks \
		colorscheme completion config configwidgets coreaddons crash \
		dbusaddons doctools filemetadata globalaccel guiaddons \
		holidays i18n iconthemes idletime itemmodels itemviews \
		jobwidgets kcmutils kdeclarative kio kirigami-addons kirigami2 \
		kpipewire kquickcharts kscreenlocker libkexiv2 libkscreen \
		libksysguard libplasma newstuff notifications package parts \
		prison runner service solid sonnet statusnotifieritem svg \
		syntaxhighlighting texteditor textwidgets userfeedback wallet \
		widgetsaddons windowsystem xmlgui ecm:build
USE_QT=		5compat base declarative location svg
USE_XORG=	ice sm x11 xau xcb xcursor xext xfixes xft xi xrender xtst
SHEBANG_FILES=	components/calendar/kconf_update/migrate-calendar-to-plugin-id.py.in

OPTIONS_DEFINE=	GTK

GTK_DESC=		Global menu bar support for GTK applications
GTK_RUN_DEPENDS=	appmenu-gtk-module>0:x11/gtk-app-menu

BUILD_DEPENDS+=	sonic-win:x11-wm/plasma6-kwin-x11
RUN_DEPENDS+=	sonic-keyboard>=6.8.4:x11/sonic-keyboard
BUILD_DEPENDS+=	${LOCALBASE}/include/SonicPolkitAgent/PolkitAgentIpc.h:sysutils/plasma6-polkit-kde-agent-1
BUILD_DEPENDS+=	${LOCALBASE}/include/SonicKeyboardLayout/KeyboardLayoutIpc.h:x11-wm/plasma6-kwin-x11
LIB_DEPENDS+=	libSonicIpc.so:devel/sonic-frameworks-ipc \
		libSonicLogging.so:devel/sonic-frameworks-logging
USE_KDE+=	kded knighttime networkmanagerqt
USE_QT+=	imageformats:run positioning shadertools
BUILD_DEPENDS+=	sonic-silver>=6.8.4:x11-themes/sonic-silver
RUN_DEPENDS+=	sonic-win:x11-wm/plasma6-kwin-x11 \
		sonic-silver>=6.8.4:x11-themes/sonic-silver

LIB_DEPENDS+=	libpolkit-qt6-core-1.so:sysutils/polkit-qt-1@qt6
USE_KDE+=	kscreen:run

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
