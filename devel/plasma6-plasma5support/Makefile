PORTNAME=	plasma5support
DISTVERSION=	6.8.0
PORTREVISION=	2
CATEGORIES=	devel kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Support components for porting from KF5/Qt5 to KF6/Qt6
WWW=		https://github.com/Sonic-DE/sonic-plasma5-support-library

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-plasma5-support-library

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext gl kde:6 qt:6
USE_GL=		gl opengl
USE_KDE=	config coreaddons guiaddons holidays i18n idletime kio \
		libksysguard libplasma notifications service solid \
		unitconversion ecm:build
USE_QT=		base declarative

CMAKE_ON=	CMAKE_DISABLE_FIND_PACKAGE_KF6NetworkManagerQt

USES+=		xorg
USE_XORG+=	x11

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
