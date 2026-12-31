PORTNAME=	qqc2-desktop-style
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	x11-themes kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Style for Qt Quick Controls 2
WWW=		https://github.com/Sonic-DE/sonic-frameworks-quick-desktop-style

LICENSE=	GPLv2+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-quick-desktop-style

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gl kde:6 qt:6 xorg
USE_GL=		opengl
USE_KDE=	colorscheme config iconthemes kirigami2 ecm:build sonnet:run
USE_QT=		base declarative tools:build
USE_XORG=	x11

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
