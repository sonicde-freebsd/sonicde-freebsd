PORTNAME=	kdeconnect-kde
DISTVERSION=	26.12.0
PORTREVISION=	1
CATEGORIES=	deskutils kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Support for KDE to interface between your phone and your computer
WWW=		https://github.com/Sonic-DE/sonic-connect

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-connect

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LICENSE=	GPLv2+

LIB_DEPENDS=	libdbus-1.so:devel/dbus libei.so:x11/libei \
		libfakekey.so:x11/libfakekey libxkbcommon.so:x11/libxkbcommon \
		libKF6PulseAudioQt.so:audio/pulseaudio-qt
BUILD_DEPENDS=	${LOCALBASE}/include/linux/input.h:devel/evdev-proto
RUN_DEPENDS=	sshpass:security/sshpass sshfs:filesystems/sshfs

USES=		cmake compiler:c++17-lang desktop-file-utils gettext-tools gl \
		kde:6 localbase:ldflags pkgconfig qt:6 ssl xorg
USE_GL=		gl opengl # GLX
USE_KDE=	bookmarks colorscheme completion config coreaddons crash \
		dbusaddons doctools guiaddons i18n iconthemes itemmodels \
		itemviews jobwidgets kcmutils kio kirigami-addons kirigami2 \
		notifications package people qqc2-desktop-style service solid \
		statusnotifieritem widgetsaddons windowsystem ecm:build
USE_QT=		base connectivity declarative multimedia
USE_XORG=	ice sm x11 xext xtst
USE_LDCONFIG=	${QT_QMLDIR}/org/kde/kdeconnect

OPTIONS_DEFINE=	DOCS

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging \
		libevdev.so:devel/libevdev
USE_KDE+=	contacts
CMAKE_OFF+=	INSTALL_UFW_APPLICATION_RULE

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
