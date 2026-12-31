PORTNAME=	sonic-frameworks-init-info
DISTVERSION=	6.33.0
CATEGORIES=	devel kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Runtime detection of the init system and seat manager for SonicDE
WWW=		https://github.com/Sonic-DE/sonic-frameworks-init-info

LICENSE=	GPLv2+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-init-info

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
