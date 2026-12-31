PORTNAME=	kwindowsystem
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	x11 kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Access to the windowing system
WWW=		https://github.com/Sonic-DE/sonic-frameworks-windowsystem

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-windowsystem

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libxcb-keysyms.so:x11/xcb-util-keysyms \
		libxkbcommon.so:x11/libxkbcommon

USES=		cmake gl kde:6 pkgconfig qt:6 xorg
USE_GL=		opengl
USE_KDE=	ecm:build
USE_QT=		base declarative tools:build
USE_XORG=	ice sm x11 xcb xext xfixes

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging \
		libxcb-icccm.so:x11/xcb-util-wm

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
