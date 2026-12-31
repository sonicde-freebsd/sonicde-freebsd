PORTNAME=	sonic-silver-sddm
DISTVERSION=	1.1.0
CATEGORIES=	x11-themes kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Sonic Silver SDDM Theme
WWW=		https://github.com/Sonic-DE/sonic-silver-sddm

LICENSE=	GPLv2+ LGPL20+
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-silver-sddm

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base

NO_ARCH=	yes
RUN_DEPENDS+=	sddm:x11/sddm

RUN_DEPENDS+=	plasma6-plasma-workspace>=6.8.4:x11/plasma6-plasma-workspace

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
