PORTNAME=	sonic-login-manager
DISTVERSION=	6.8.4
CATEGORIES=	x11 kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Sonic Login Manager
WWW=		https://github.com/Sonic-DE/sonic-login-manager

LICENSE=	GPLv2+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-login-manager

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

RUN_DEPENDS+=	sonic-keyboard>=6.8.4:x11/sonic-keyboard
USES+=		xorg
LIB_DEPENDS+=	libSonicInitInfo.so:devel/sonic-frameworks-init-info \
		libSonicIpc.so:devel/sonic-frameworks-ipc \
		libSonicLogging.so:devel/sonic-frameworks-logging
USE_KDE+=	auth colorscheme config dbusaddons i18n iconthemes kcmutils \
		kio libkscreen libplasma package plasma-workspace windowsystem
USE_QT+=	declarative shadertools tools:build
USE_XORG+=	xau
CMAKE_ON+=	INSTALL_PAM_CONFIGURATION
CMAKE_ARGS+=	-DPAM_OS_CONFIGURATION=freebsd
BUILD_DEPENDS+=	Xorg:x11-servers/xorg-server
RUN_DEPENDS+=	Xorg:x11-servers/xorg-server

USE_KDE+=	archive coreaddons kdeclarative svg
RUN_DEPENDS+=	sonic-silver>=6.8.4:x11-themes/sonic-silver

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
