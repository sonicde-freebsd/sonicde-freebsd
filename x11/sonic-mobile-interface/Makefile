PORTNAME=	sonic-mobile-interface
DISTVERSION=	6.8.4
CATEGORIES=	x11 kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	SonicDE interface for mobile devices
WWW=		https://github.com/Sonic-DE/sonic-mobile-interface

LICENSE=	GPLv3+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-mobile-interface

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

BUILD_DEPENDS+=	sonic-win:x11-wm/plasma6-kwin-x11
RUN_DEPENDS+=	sonic-keyboard>=6.8.4:x11/sonic-keyboard
RUN_DEPENDS+=	sonic-silver>=6.8.4:x11-themes/sonic-silver
USES+=		xorg
LIB_DEPENDS+=	libQCoro6Core.so:devel/qcoro \
		libSonicLogging.so:devel/sonic-frameworks-logging \
		libepoxy.so:graphics/libepoxy libudev.so:devel/libudev-devd
USE_KDE+=	activities auth config dbusaddons globalaccel i18n itemmodels \
		jobwidgets kcmutils kio kirigami-addons libkscreen libplasma \
		networkmanagerqt notifications package plasma-workspace \
		service windowsystem
USE_QT+=	declarative multimedia sensors
USE_XORG+=	xcb
RUN_DEPENDS+=	ffmpeg:multimedia/ffmpeg

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
