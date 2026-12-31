PORTNAME=	powerdevil
DISTVERSION=	6.8.4
PORTREVISION=	2
CATEGORIES=	sysutils kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Manages the power consumption settings of a Plasma shell
WWW=		https://github.com/Sonic-DE/sonic-power-management

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-power-management

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libudev.so:devel/libudev-devd
RUN_DEPENDS=	${LOCALBASE}/libexec/upowerd:sysutils/upower

USES=		cmake gettext gl kde:6 qt:6
USE_GL=		gl opengl
USE_KDE=	activities auth colorscheme completion config configwidgets \
		coreaddons crash dbusaddons doctools globalaccel i18n idletime \
		itemmodels jobwidgets kcmutils kio kirigami2 libkscreen \
		notifications notifyconfig plasma-workspace service solid \
		widgetsaddons windowsystem xmlgui ecm:build
USE_QT=		base declarative

USES+=		xorg
LIB_DEPENDS+=	libQCoro6Core.so:devel/qcoro
USE_KDE+=	libplasma runner
USE_XORG+=	xcb

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
