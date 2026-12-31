PORTNAME=	kactivitymanagerd
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	x11 kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	System service to manage user's activities, track the usage patterns etc
WWW=		https://github.com/Sonic-DE/sonic-activity-manager-daemon

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-activity-manager-daemon

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

BUILD_DEPENDS=	${LOCALBASE}/include/boost/range/algorithm.hpp:devel/boost-libs

USES=		cmake gettext gl kde:6 qt:6 xorg
USE_GL=		gl opengl
USE_KDE=	colorscheme config configwidgets coreaddons crash dbusaddons \
		globalaccel i18n kio service widgetsaddons windowsystem xmlgui \
		ecm:build
USE_QT=		5compat base sqldriver-sqlite
USE_XORG=	x11

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
