PORTNAME=	plasma-disks
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	sysutils kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Monitors S.M.A.R.T. capable devices for imminent failure
WWW=		https://github.com/Sonic-DE/sonic-disks

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-disks

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

RUN_DEPENDS=	smartmontools>0:sysutils/smartmontools

USES=		cmake gettext gl kde:6 qt:6
USE_KDE=	auth config coreaddons dbusaddons i18n kcmutils kio \
		notifications package service solid ecm:build
USE_GL=		gl opengl
USE_QT=		base declarative

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
