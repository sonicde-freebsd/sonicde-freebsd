PORTNAME=	kscreen
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	x11 kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	KDE screen management software
WWW=		https://github.com/Sonic-DE/sonic-screen

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-screen

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6 gl
USE_KDE=	colorscheme config configwidgets coreaddons dbusaddons \
		globalaccel i18n iconthemes itemmodels kcmutils kimageformats \
		svg widgetsaddons windowsystem xmlgui ecm:build
# Plasma
USE_KDE+=	libkscreen libplasma plasma5support
USE_GL=		gl opengl
USE_QT=		base declarative sensors

USES+=		xorg
USE_KDE+=	crash service
USE_XORG+=	x11 xcb
USE_KDE+=	kimageformats:run

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
