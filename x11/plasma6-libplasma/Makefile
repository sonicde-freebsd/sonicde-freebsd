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
