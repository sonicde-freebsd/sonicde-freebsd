PORTNAME=	xdg-desktop-portal-kde
DISTVERSION=	6.8.4
PORTREVISION=	2
CATEGORIES=	deskutils kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Backend implementation for xdg-desktop-portal that is using Qt/KDE
WWW=		https://github.com/Sonic-DE/xdg-desktop-portal-sonicde

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	xdg-desktop-portal-sonicde

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

BUILD_DEPENDS=	${LOCALBASE}/include/linux/input-event-codes.h:devel/evdev-proto
LIB_DEPENDS=	libxkbcommon.so:x11/libxkbcommon
RUN_DEPENDS=	xdg-desktop-portal>0:deskutils/xdg-desktop-portal

USES=		cmake gettext gl kde:6 pkgconfig qt:6
USE_KDE=	bookmarks completion config coreaddons globalaccel i18n \
		iconthemes itemviews jobwidgets kio kirigami2 notifications \
		service solid statusnotifieritem widgetsaddons windowsystem \
		ecm:build
# KDE Plasma
USE_KDE+=	auth codecs configwidgets kdeclarative xmlgui plasma-workspace
USE_QT=		base declarative
USE_GL=		gl opengl

USES+=		xorg
LIB_DEPENDS+=	libei.so:x11/libei libeis.so:x11/libei \
		libpipewire-0.3.so:multimedia/pipewire \
		libxcb-ewmh.so:x11/xcb-util-wm \
		libxcb-image.so:x11/xcb-util-image \
		libxcb-render-util.so:x11/xcb-util-renderutil
USE_KDE+=	crash
USE_XORG+=	xcb

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
