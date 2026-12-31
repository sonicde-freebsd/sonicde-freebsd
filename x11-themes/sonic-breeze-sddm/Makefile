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
_USES_stage+=	105:sonic-stage-dirs 855:sonic-plist

sonic-stage-dirs:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . -type d > ${WRKDIR}/sonic.dirs
	@LC_ALL=C ${SORT} -o ${WRKDIR}/sonic.dirs ${WRKDIR}/sonic.dirs

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} > ${WRKDIR}/sonic.plist
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . -type d -empty > ${WRKDIR}/sonic.empty
	@LC_ALL=C ${SORT} -o ${WRKDIR}/sonic.empty ${WRKDIR}/sonic.empty
	@LC_ALL=C comm -13 ${WRKDIR}/sonic.dirs ${WRKDIR}/sonic.empty | \
		${SED} 's,^\./,@dir ,' >> ${WRKDIR}/sonic.plist
	@test -s ${WRKDIR}/sonic.plist
	@cat ${WRKDIR}/sonic.plist >> ${TMPPLIST}

.include <bsd.port.mk>
