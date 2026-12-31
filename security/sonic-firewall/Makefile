PORTNAME=	sonic-firewall
DISTVERSION=	6.8.4
CATEGORIES=	security kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Control Panel for your system firewall
WWW=		https://github.com/Sonic-DE/sonic-firewall

LICENSE=	GPLv2+ LGPL20+
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-firewall

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

LIB_DEPENDS+=	libSonicInitInfo.so:devel/sonic-frameworks-init-info \
		libSonicIpc.so:devel/sonic-frameworks-ipc \
		libSonicLogging.so:devel/sonic-frameworks-logging
USE_KDE+=	auth config coreaddons i18n kcmutils
USE_QT+=	declarative
CMAKE_OFF+=	BUILD_FIREWALLD_BACKEND BUILD_UFW_BACKEND MANUAL_INITS
USES+=		python:build

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
