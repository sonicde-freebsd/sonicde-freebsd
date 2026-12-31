PORTNAME=	sonic-tv-interface
DISTVERSION=	6.8.4
CATEGORIES=	x11 kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	SonicDE interface for TVs
WWW=		https://github.com/Sonic-DE/sonic-tv-interface

LICENSE=	GPLv2+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-tv-interface

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

BUILD_DEPENDS=	${LOCALBASE}/include/linux/input-event-codes.h:devel/evdev-proto

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

RUN_DEPENDS+=	sonic-keyboard>=6.8.4:x11/sonic-keyboard
RUN_DEPENDS+=	sonic-silver>=6.8.4:x11-themes/sonic-silver
LIB_DEPENDS+=	libQCoro6Core.so:devel/qcoro libSDL3.so:devel/sdl3
USE_KDE+=	activities activities-stats config dbusaddons globalaccel i18n \
		iconthemes kcmutils kio kirigami2 libkscreen libplasma \
		notifications plasma-workspace svg windowsystem
USE_QT+=	declarative multimedia webengine

USE_KDE+=	auth codecs completion configwidgets coreaddons itemmodels \
		jobwidgets kirigami-addons package service solid widgetsaddons \
		kscreen:run kde-cli-tools:run xdg-desktop-portal-kde:run
RUN_DEPENDS+=	sonic-win:x11-wm/plasma6-kwin-x11 \
		sonic-network-manager>=6.8.4:net-mgmt/sonic-network-manager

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
