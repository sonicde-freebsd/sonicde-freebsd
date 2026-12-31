PORTNAME=	breeze
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	x11-themes kde
PKGNAMEPREFIX=	plasma6-
PKGNAMESUFFIX=	-${FLAVOR}

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Artwork, styles and assets for the Breeze visual style for the Plasma Desktop
WWW=		https://github.com/Sonic-DE/sonic-breeze

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-breeze

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

FLAVORS=	qt6
FLAVOR?=	qt6

USES=		cmake gettext gl xorg
USES+=		${${FLAVOR}_USES}
USE_GL=		gl opengl
USE_KDE=	${${FLAVOR}_USE_KDE}
USE_QT=		${${FLAVOR}_USE_QT}
USE_XORG=	x11

CMAKE_ON=	${${FLAVOR}_CMAKE_ON}
CMAKE_OFF=	${${FLAVOR}_CMAKE_OFF}

# Qt6 flavor
qt6_USES=	kde:6 qt:6
qt6_USE_KDE=	colorscheme config configwidgets coreaddons decoration \
		frameworkintegration guiaddons i18n iconthemes kcmutils \
		kirigami2 widgetsaddons windowsystem ecm:build
qt6_USE_QT=	base declarative
qt6_CMAKE_ON=	BUILD_QT6
qt6_CMAKE_OFF=	BUILD_QT5

USE_QT+=	svg

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
