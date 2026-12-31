PORTNAME=	oxygen-icons
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	x11-themes kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	The Oxygen icon theme for KDE
WWW=		https://github.com/Sonic-DE/sonic-oxygen-icons

LICENSE=	LGPL21+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-oxygen-icons

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake kde:6 qt:6
USE_KDE=	ecm:build # We only install icons.

USE_QT=		tools:build

NO_ARCH=	yes

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

post-extract:
	${RM} ${WRKSRC}/applets/22x22/.AI-SVG-icon-cleanup-instructions.md

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
