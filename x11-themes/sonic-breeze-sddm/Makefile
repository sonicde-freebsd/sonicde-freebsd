PORTNAME=	sonic-breeze-sddm
DISTVERSION=	6.8.4
CATEGORIES=	x11-themes kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Sonic Breeze SDDM Theme
WWW=		https://github.com/Sonic-DE/sonic-breeze-sddm

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-breeze-sddm

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base

RUN_DEPENDS+=	plasma6-plasma-workspace>=6.8.4:x11/plasma6-plasma-workspace
NO_ARCH=	yes

RUN_DEPENDS+=	plasma6-plasma-workspace-wallpapers>=6.8.4:x11-themes/plasma6-plasma-workspace-wallpapers

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
