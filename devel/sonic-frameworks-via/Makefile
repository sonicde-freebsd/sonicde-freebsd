PORTNAME=	sonic-frameworks-via
DISTVERSION=	6.33.0
CATEGORIES=	devel kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Desktop keyboard configurator for QMK keyboards
WWW=		https://github.com/Sonic-DE/sonic-frameworks-via

LICENSE=	BSD2CLAUSE LGPL21 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-via

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
