PORTNAME=	oxygen
DISTVERSION=	6.8.4
PORTREVISION=	2
CATEGORIES=	x11-themes kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Oxygen Style for Qt/KDE Applications
WWW=		https://github.com/Sonic-DE/sonic-oxygen

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-oxygen

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libxkbcommon.so:x11/libxkbcommon

USES=		cmake gettext gl kde:6 qt:6 xorg
USE_GL=		gl opengl
USE_KDE=	colorscheme completion config configwidgets coreaddons \
		decoration frameworkintegration guiaddons i18n iconthemes \
		kcmutils libplasma service widgetsaddons windowsystem \
		ecm:build
USE_QT=		base declarative
USE_XORG=	x11 xcb

CMAKE_ON=	BUILD_QT6
CMAKE_OFF=	BUILD_QT5

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
