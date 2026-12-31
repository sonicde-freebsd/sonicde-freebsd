PORTNAME=	spectacle
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	graphics kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	SonicDE screen capture program
WWW=		https://github.com/Sonic-DE/sonic-screenies

LICENSE=	GPLv2+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-screenies

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libxcb-cursor.so:x11/xcb-util-cursor \
		libxcb-image.so:x11/xcb-util-image libxcb-util.so:x11/xcb-util \
		libtesseract.so:graphics/tesseract \
		libKQuickImageEditor.so:graphics/kquickimageeditor

USES=		cmake compiler:c++20-lang gettext kde:6 localbase pkgconfig \
		qt:6 xorg
USE_KDE=	config coreaddons crash dbusaddons globalaccel guiaddons i18n \
		kio kirigami2 notifications prison purpose statusnotifieritem \
		widgetsaddons windowsystem xmlgui doctools:build ecm:build
# KDE Plasma
USE_QT=		base declarative multimedia
USE_XORG=	x11 xcb xfixes

LIB_DEPENDS+=	libavcodec.so:multimedia/ffmpeg \
		libopencv_core.so:graphics/opencv libpulse.so:audio/pulseaudio

USE_KDE+=	kpipewire:run

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
