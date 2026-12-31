PORTNAME=	qqc2-breeze-style
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	x11-themes kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Breeze inspired QQC2 Style
WWW=		https://github.com/Sonic-DE/sonic-frameworks-quick-silver-style

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-quick-silver-style

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gl kde:6 qt:6
USE_KDE=	colorscheme config guiaddons iconthemes kirigami2 ecm:build
USE_GL=		gl opengl
USE_QT=		base declarative

USE_KDE+=	codecs

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
