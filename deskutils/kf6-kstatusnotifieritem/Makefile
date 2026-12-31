PORTNAME=	kstatusnotifieritem
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	deskutils kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Implementation of Status Notifier Items
WWW=		https://github.com/Sonic-DE/sonic-frameworks-status-notification

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-status-notification

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gl kde:6 qt:6 xorg
USE_GL=		opengl
USE_KDE=	windowsystem ecm:build
USE_QT=		base tools:build
USE_XORG=	x11

CMAKE_OFF=	BUILD_PYTHON_BINDINGS

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
