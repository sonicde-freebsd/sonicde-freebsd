PORTNAME=	plasma-systemmonitor
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	sysutils kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Interface for monitoring system sensors, process information and other system resources
WWW=		https://github.com/Sonic-DE/sonic-system-monitor

LICENSE=	GPLv2+ LGPL20+
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-system-monitor

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext gl kde:6 python:run qt:6 shebangfix xorg
USE_KDE=	attica config coreaddons dbusaddons globalaccel i18n \
		itemmodels kio kirigami-addons kcmutils kquickcharts \
		libksysguard newstuff package service windowsystem ecm:build \
		ksystemstats:run
USE_QT=		base declarative
USE_XORG=	x11
USE_GL=		gl opengl

SHEBANG_FILES=	kconf_update/plasma-systemmonitor-replace-vmpss.py

USE_KDE+=	crash

USE_KDE+=	iconthemes kdeclarative kirigami2:run

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
