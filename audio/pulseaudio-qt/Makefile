PORTNAME=	pulseaudio-qt
DISTVERSION=	1.9.0
PORTREVISION=	1
CATEGORIES=	audio kde
PKGNAMESUFFIX=	6

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Pulseaudio bindings for Qt
WWW=		https://github.com/Sonic-DE/sonic-pulseaudio-library

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-pulseaudio-library

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LICENSE=	LGPL21 LGPL3
LICENSE_COMB=	dual

LIB_DEPENDS=	libpulse.so:audio/pulseaudio

USES=		cmake compiler:c++20-lang gettext gl gnome kde:6 pkgconfig \
		qt:6
USE_GL=		gl opengl # GLX
USE_GNOME=	glib20
USE_KDE=	ecm:build
USE_QT=		base

USE_QT+=	declarative

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
