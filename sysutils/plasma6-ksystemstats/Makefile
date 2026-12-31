PORTNAME=	ksystemstats
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	sysutils kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Plugin based system monitoring daemon
WWW=		https://github.com/Sonic-DE/sonic-system-stats

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-system-stats

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libudev.so:devel/libudev-devd

USES=		cmake gettext gl kde:6 qt:6
USE_GL=		gl opengl
USE_KDE=	coreaddons dbusaddons i18n kio libksysguard solid ecm:build
USE_QT=		base

CMAKE_ON=	CMAKE_DISABLE_FIND_PACKAGE_KF6NetworkManagerQt

USE_KDE+=	crash networkmanagerqt

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
