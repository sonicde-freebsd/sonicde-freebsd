PORTNAME=	kscreenlocker
DISTVERSION=	6.8.4
PORTREVISION=	2
CATEGORIES=	security kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Library and components for secure lock screen architecture
WWW=		https://github.com/Sonic-DE/sonic-screenlocker

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-screenlocker

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

BUILD_DEPENDS=	ck-list-sessions:sysutils/consolekit2
RUN_DEPENDS=	ck-list-sessions:sysutils/consolekit2 dbus-send:devel/dbus \
		unix-selfauth-helper>=1.0:security/unix-selfauth-helper

USES=		cmake gettext-tools gl kde:6 pkgconfig qt:6 xorg
USE_GL=		opengl
USE_KDE=	crash globalaccel i18n idletime kcmutils kio notifications \
		solid svg windowsystem xmlgui ecm:build
# KDE Plasma
USE_KDE+=	libkscreen libplasma
USE_QT=		base declarative tools:build
USE_XORG=	x11

RUN_DEPENDS+=	sonic-keyboard>=6.8.4:x11/sonic-keyboard
LIB_DEPENDS+=	libSonicIpc.so:devel/sonic-frameworks-ipc \
		libSonicLogging.so:devel/sonic-frameworks-logging
USE_KDE+=	colorscheme
USE_XORG+=	xcb

USE_KDE+=	config coreaddons package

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
