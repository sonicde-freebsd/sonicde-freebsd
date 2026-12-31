PORTNAME=	sonic-drawing-tablet
DISTVERSION=	6.8.4
CATEGORIES=	x11 kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	GUI for Wacom Linux drivers that supports different button/pen layout profiles
WWW=		https://github.com/Sonic-DE/sonic-drawing-tablet

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-drawing-tablet

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

USES+=		xorg
LIB_DEPENDS+=	libwacom.so:x11/libwacom
USE_KDE+=	config coreaddons dbusaddons doctools:build globalaccel i18n \
		kcmutils kio libplasma notifications widgetsaddons \
		windowsystem xmlgui
USE_QT+=	declarative
USE_XORG+=	x11 xcb xi
BUILD_DEPENDS+=	${LOCALBASE}/libdata/pkgconfig/xorg-wacom.pc:x11-drivers/xf86-input-wacom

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
