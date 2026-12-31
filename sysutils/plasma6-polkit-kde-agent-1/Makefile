PORTNAME=	polkit-kde-agent-1
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	sysutils kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	SonicDE authentication agent for polkit
WWW=		https://github.com/Sonic-DE/sonic-polkit-agent

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-polkit-agent

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libpolkit-qt6-agent-1.so:sysutils/polkit-qt-1@qt6

USES=		cmake gettext gl kde:6 qt:6 xorg
USE_GL=		gl opengl
USE_KDE=	coreaddons crash dbusaddons i18n kirigami2 notifications \
		windowsystem ecm:build
USE_QT=		base declarative tools
USE_XORG=	x11

LIB_DEPENDS+=	libSonicIpc.so:devel/sonic-frameworks-ipc \
		libSonicLogging.so:devel/sonic-frameworks-logging \
		libpolkit-qt6-core-1.so:sysutils/polkit-qt-1@qt6

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
