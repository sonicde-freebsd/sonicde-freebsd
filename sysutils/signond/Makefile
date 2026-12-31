PORTNAME=	signon
DISTVERSION=	8.61.2.3
PORTREVISION=	2
CATEGORIES=	sysutils kde
PKGNAMESUFFIX=	-qt6

MAINTAINER=	ports@FreeBSD.org
COMMENT=	D-Bus service performing user authentication
WWW=		https://github.com/Sonic-DE/sonic-frameworks-sso

LICENSE=	LGPL20

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-sso

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

USE_QT+=	sqldriver-sqlite:run

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
