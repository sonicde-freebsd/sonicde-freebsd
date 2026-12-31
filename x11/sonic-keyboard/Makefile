PORTNAME=	sonic-keyboard
DISTVERSION=	6.8.4
CATEGORIES=	x11 kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Virtual keyboard for Qt-based desktops with SonicDE X11 integration
WWW=		https://github.com/Sonic-DE/sonic-keyboard

LICENSE=	GPLv3 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-keyboard

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

LIB_DEPENDS+=	libxkbcommon.so:x11/libxkbcommon
USE_KDE+=	config coreaddons crash i18n kcmutils libplasma
USE_QT+=	declarative multimedia virtualkeyboard

USE_KDE+=	configwidgets itemmodels kirigami2:run kirigami-addons:run

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
