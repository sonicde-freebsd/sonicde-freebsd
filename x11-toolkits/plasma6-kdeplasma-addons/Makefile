PORTNAME=	kdeplasma-addons
DISTVERSION=	6.8.4
PORTREVISION=	3
CATEGORIES=	x11-toolkits kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	All kind of add-ons to improve your Plasma experience
WWW=		https://github.com/Sonic-DE/sonic-workspace-addons

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-workspace-addons

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

BUILD_DEPENDS=	${LOCALBASE}/share/cmake/Corrosion.cmake:devel/corrosion
LIB_DEPENDS=	libicuuc.so:devel/icu

USES=		cmake gettext-tools gl kde:6 qt:6 xorg
USE_GL=		opengl
USE_KDE=	auth config coreaddons dbusaddons globalaccel guiaddons \
		holidays i18n jobwidgets kcmutils kdeclarative kio newstuff \
		notifications runner service sonnet svg unitconversion xmlgui \
		ecm:build itemmodels:run kirigami-addons:run
# KDE Plasma
USE_KDE+=	libplasma
USE_QT=		base declarative shadertools:build quick3d:run
USE_XORG=	x11

OPTIONS_DEFINE=		WEBENGINE
OPTIONS_DEFAULT_aarch64=	WEBENGINE
OPTIONS_DEFAULT_amd64=		WEBENGINE
OPTIONS_DEFAULT_armv7=		WEBENGINE
OPTIONS_DEFAULT_i386=		WEBENGINE
OPTIONS_DEFAULT_powerpc64le=	WEBENGINE

WEBENGINE_DESC=		Dictionary and web browser applets (requires QtWebEngine)
WEBENGINE_USE=		QT=webengine
WEBENGINE_CMAKE_BOOL_OFF=	CMAKE_DISABLE_FIND_PACKAGE_Qt6WebEngineQuick

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging
RUN_DEPENDS+=	konsole>=26.12.0:x11/konsole

LIB_DEPENDS+=	libSonicVia.so:devel/sonic-frameworks-via
USE_KDE+=	plasma-workspace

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
