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
