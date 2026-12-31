PORTNAME=	kpipewire
DISTVERSION=	6.8.4
PORTREVISION=	2
CATEGORIES=	audio kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Components relating to Flatpak 'pipewire' use in Plasma
WWW=		https://github.com/Sonic-DE/sonic-pipewire

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-pipewire

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libavcodec.so:multimedia/ffmpeg libdrm.so:graphics/libdrm \
		libepoxy.so:graphics/libepoxy \
		libpipewire-0.3.so:multimedia/pipewire \
		libva.so:multimedia/libva libxkbcommon.so:x11/libxkbcommon

USES=		cmake gettext gl kde:6 pkgconfig qt:6
USE_GL=		egl gbm gl opengl
USE_KDE=	coreaddons i18n ecm:build
USE_QT=		base declarative

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
