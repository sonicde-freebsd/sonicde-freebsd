PORTNAME=	breeze-icons
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	x11-themes kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Default KDE icon theme
WWW=		https://github.com/Sonic-DE/sonic-silver-icons

LICENSE=	LGPL3+ LGPL21
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-silver-icons

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

BUILD_DEPENDS=	${PYTHON_PKGNAMEPREFIX}lxml>=4.9.3:devel/py-lxml@${PY_FLAVOR}

USES=		cmake gl kde:6 qt:6 shebangfix python:build
USE_GL=		opengl
USE_KDE=	ecm:build
USE_LDCONFIG=	yes
USE_QT=		base

SHEBANG_FILES=	tools/generate-24px-versions.py \
		tools/svg-xml-script-template.py

CMAKE_ON=	BINARY_ICONS_RESOURCE WITH_ICON_GENERATION

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
