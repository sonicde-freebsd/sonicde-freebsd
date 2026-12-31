PORTNAME=	kirigami
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	x11-toolkits kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	QtQuick components for building adaptable UIs
WWW=		https://github.com/Sonic-DE/sonic-frameworks-quick-ui

LICENSE=	GPLv2+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-quick-ui

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libxkbcommon.so:x11/libxkbcommon

USES=		cmake gl kde:6 qt:6
USE_GL=		opengl
USE_KDE=	ecm:build
USE_QT=		base declarative shadertools svg tools:build

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
