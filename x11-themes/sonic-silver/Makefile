PORTNAME=	sonic-silver
DISTVERSION=	6.8.4
CATEGORIES=	x11-themes kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Artwork, styles and assets for the Silver visual style for SonicDE
WWW=		https://github.com/Sonic-DE/sonic-silver

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-silver

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging
USE_KDE+=	colorscheme config coreaddons decoration frameworkintegration \
		guiaddons i18n iconthemes kcmutils kirigami2 windowsystem
USE_QT+=	declarative svg

USE_KDE+=	configwidgets libplasma

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
