PORTNAME=	kglobalacceld
DISTVERSION=	6.8.4
PORTREVISION=	2
CATEGORIES=	x11 kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Daemon providing Global Keyboard Shortcut (Accelerator) functionality
WWW=		https://github.com/Sonic-DE/sonic-keybind-daemon

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-keybind-daemon

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gl kde:6 qt:6
USE_GL=		gl opengl
USE_KDE=	config coreaddons globalaccel jobwidgets kio service ecm:build
USE_QT=		base

USES+=		xorg
LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging
USE_KDE+=	crash dbusaddons windowsystem
USE_XORG+=	xcb

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
