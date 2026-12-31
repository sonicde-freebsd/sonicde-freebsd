PORTNAME=	libkscreen
DISTVERSION=	6.8.4
PORTREVISION=	2
CATEGORIES=	x11 kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	KDE screen management software
WWW=		https://github.com/Sonic-DE/sonic-screen-library

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-screen-library

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libxkbcommon.so:x11/libxkbcommon
RUN_DEPENDS=	${LOCALBASE}/share/hwdata/pnp.ids:misc/hwdata

USES=		cmake compiler:c++11-lib gl kde:6 pkgconfig qt:6
USE_GL=		gl opengl
USE_KDE=	ecm:build
USE_QT=		base tools:build

USES+=		xorg
LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging
USE_XORG+=	xcb

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

post-patch:
# Looking for pnp.ids
	@${REINPLACE_CMD} -e 's|/usr/local|${LOCALBASE}|' ${WRKSRC}/src/edid.cpp

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
