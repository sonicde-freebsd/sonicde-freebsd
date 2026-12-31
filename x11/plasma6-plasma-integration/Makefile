PORTNAME=	plasma-integration
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	x11 kde
PKGNAMEPREFIX=	plasma6-
PKGNAMESUFFIX=	-${FLAVOR}

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Plasma 6 theme integration plugins for Qt6
WWW=		https://github.com/Sonic-DE/sonic-qt-theme-bridge

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-qt-theme-bridge

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

FLAVORS=	qt6
FLAVOR?=	qt6

.if ${FLAVOR:Mqt5}
.endif

LIB_DEPENDS=	libxkbcommon.so:x11/libxkbcommon
RUN_DEPENDS=	hack-font>0:x11-fonts/hack-font \
		noto-basic>0:x11-fonts/noto-basic \
		noto-emoji>0:x11-fonts/noto-emoji

USES=		cmake gettext gl xorg
USES+=		${${FLAVOR}_USES}
USE_KDE=	${${FLAVOR}_USE_KDE}
USE_GL=		gl opengl
USE_XORG=	x11 xcb xcursor
USE_QT=		${${FLAVOR}_USE_QT}

CMAKE_ON=	${${FLAVOR}_CMAKE_ON}
CMAKE_OFF=	${${FLAVOR}_CMAKE_OFF}

# Qt6 flavor
qt6_USES=	kde:6 qt:6
qt6_USE_KDE=	bookmarks breeze colorscheme completion config coreaddons \
		guiaddons i18n iconthemes itemviews jobwidgets kio \
		notifications service solid statusnotifieritem widgetsaddons \
		windowsystem xdg-desktop-portal-kde ecm:build
qt6_USE_QT=	base declarative
qt6_CMAKE_ON=	BUILD_QT6
qt6_CMAKE_OFF=	BUILD_QT5

USE_KDE+=	configwidgets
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
