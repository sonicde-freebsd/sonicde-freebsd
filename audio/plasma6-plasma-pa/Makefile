PORTNAME=	plasma-pa
DISTVERSION=	6.8.4
PORTREVISION=	2
CATEGORIES=	audio kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Plasma applet for audio volume management using PulseAudio
WWW=		https://github.com/Sonic-DE/sonic-audio-applet-pulse

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-audio-applet-pulse

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libcanberra.so:audio/libcanberra libpulse.so:audio/pulseaudio \
		libKF6PulseAudioQt.so:audio/pulseaudio-qt
RUN_DEPENDS=	${LOCALBASE}/share/sounds/freedesktop/index.theme:audio/freedesktop-sound-theme \
		libcanberra-pulse>0:audio/libcanberra-pulse

USES=		cmake compiler:c++17-lang gettext gl gnome kde:6 pkgconfig \
		qt:6
USE_KDE=	config coreaddons dbusaddons doctools globalaccel i18n \
		kcmutils kdeclarative kirigami2 libplasma statusnotifieritem \
		svg ecm:build itemmodels:run kirigami-addons:run
USE_GL=		gl opengl
USE_GNOME=	glib20
USE_QT=		base declarative

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging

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
