PORTNAME=	kquickimageeditor
DISTVERSION=	0.7.0.1
PORTREVISION=	1
CATEGORIES=	graphics kde
PKGNAMESUFFIX=	-qt6

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Simple image editor for QtQuick applications
WWW=		https://github.com/Sonic-DE/sonic-quick-image-editor

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-quick-image-editor

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LICENSE=	LGPL21+
LICENSE_FILE=	${WRKSRC}/LICENSES/LGPL-2.1-or-later.txt

LIB_DEPENDS=	libhwy.so:devel/highway

USES=		cmake compiler:c++17-lang gl kde:6 qt:6
USE_GL=		gl opengl
USE_KDE=	config ecm:build
USE_QT=		base declarative shadertools
USE_LDCONFIG=	yes

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
