PORTNAME=	libplasma
DISTVERSION=	6.8.4
PORTREVISION=	2
CATEGORIES=	x11 kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Shared libraries for Plasma Desktop
WWW=		https://github.com/Sonic-DE/sonic-interface-libraries

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-interface-libraries

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext gl kde:6 pkgconfig qt:6
USE_GL=		egl gl opengl
USE_KDE=	activities archive colorscheme completion config configwidgets \
		coreaddons globalaccel guiaddons i18n iconthemes jobwidgets \
		kio kirigami2 notifications package service solid svg \
		widgetsaddons windowsystem ecm:build
USE_QT=		base declarative svg

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging

USE_KDE+=	itemmodels

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
