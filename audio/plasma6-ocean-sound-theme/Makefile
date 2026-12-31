PORTNAME=	ocean-sound-theme
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	audio kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Ocean Sound Theme for Plasma
WWW=		https://github.com/Sonic-DE/sonic-silver-sound-theme

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-silver-sound-theme

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake:noninja kde:6 qt:6
USE_KDE=	ecm:build
USE_QT=		base:build
NO_ARCH=	yes

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
