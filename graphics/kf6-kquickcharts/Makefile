PORTNAME=	kquickcharts
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	graphics kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	QtQuick module providing high-performance charts
WWW=		https://github.com/Sonic-DE/sonic-frameworks-quick-charts

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-quick-charts

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gl kde:6 qt:6
USE_GL=		opengl
USE_KDE=	ecm:build
USE_QT=		base declarative shadertools

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
