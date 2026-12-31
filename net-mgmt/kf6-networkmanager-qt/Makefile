PORTNAME=	networkmanager-qt
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	net-mgmt kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Qt wrapper for NetworkManager API
WWW=		https://github.com/Sonic-DE/sonic-frameworks-networkmanager

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-networkmanager

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libnm.so:net-mgmt/networkmanager-shim

USES=		cmake gettext-runtime kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base declarative

CMAKE_ARGS=	-DKF_IGNORE_PLATFORM_CHECK=true

USE_KDE+=	config

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
