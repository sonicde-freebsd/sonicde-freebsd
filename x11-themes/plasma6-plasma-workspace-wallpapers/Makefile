PORTNAME=	plasma-workspace-wallpapers
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	x11-themes kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Wallpapers for Plasma Workspaces
WWW=		https://github.com/Sonic-DE/sonic-workspace-wallpapers

LICENSE=	GPLv2 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-workspace-wallpapers

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake kde:6 qt:6
USE_KDE=	ecm:build
USE_QT=		base declarative
NO_ARCH=	yes

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
