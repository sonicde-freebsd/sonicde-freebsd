PORTNAME=	pyside6
DISTVERSION=	6.12.1
PORTREVISION=	1
CATEGORIES=	devel kde
PKGNAMEPREFIX=	${PYTHON_PKGNAMEPREFIX}

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Python Qt bindings for Qt 6
WWW=		https://github.com/Sonic-DE/sonic-pyside

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-pyside

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LICENSE=	LGPL3

BUILD_DEPENDS=	${LOCALBASE}/include/vulkan/vulkan.h:graphics/vulkan-headers \
		${PYTHON_PKGNAMEPREFIX}shiboken6-tools>=6.12.1:devel/shiboken6-tools@${PY_FLAVOR}
LIB_DEPENDS=	libshiboken6.abi${PYTHON_MAJOR_VER}.so:devel/shiboken6@${PY_FLAVOR} \
		libxkbcommon.so:x11/libxkbcommon

USES=		cmake gl llvm:lib,21,noexport python qt:6
USE_GL=		opengl
USE_LDCONFIG=	${PREFIX}/PySide6
USE_PYTHON=	flavors
USE_QT=		3d base charts canvaspainter connectivity datavis3d \
		declarative doc graphs httpserver imageformats location \
		multimedia networkauth positioning quick3d quicktimeline \
		remoteobjects scxml sensors serialbus serialport shadertools \
		speech svg tools translations webchannel websockets

CONFIGURE_ENV=	LLVM_INSTALL_DIR="${LLVM_PREFIX}/lib/cmake/llvm"

PATCH_WRKSRC=	${WRKSRC:H:H}
WRKSRC_SUBDIR=	sources/pyside6

BUILD_DEPENDS+=	${PYTHON_PKGNAMEPREFIX}numpy>=1.16:math/py-numpy@${PY_FLAVOR}
RUN_DEPENDS+=	${PYTHON_PKGNAMEPREFIX}numpy>=1.16:math/py-numpy@${PY_FLAVOR}
CMAKE_ARGS+=	-DNUMPY_INCLUDE_DIR:PATH="${PYTHON_SITELIBDIR}/numpy/_core/include"

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	105:sonic-stage-dirs 855:sonic-plist

.include <bsd.port.pre.mk>

.if ${ARCH} == aarch64 || ${ARCH} == amd64 || ${ARCH} == i386 || ${ARCH} == powerpc64le
USE_QT+=	pdf webengine webview
.else
CMAKE_ON+=	CMAKE_DISABLE_FIND_PACKAGE_Qt6WebEngineCore \
		CMAKE_DISABLE_FIND_PACKAGE_Qt6WebEngineQuick \
		CMAKE_DISABLE_FIND_PACKAGE_Qt6WebEngineWidgets \
		CMAKE_DISABLE_FIND_PACKAGE_Qt6WebView
.endif

post-install:
	${PYTHON_CMD} ${PYTHON_LIBDIR}/compileall.py -f -d ${PYTHONPREFIX_SITELIBDIR}/PySide6 ${STAGEDIR}${PYTHONPREFIX_SITELIBDIR}/PySide6
	${PYTHON_CMD} -O ${PYTHON_LIBDIR}/compileall.py -f -d ${PYTHONPREFIX_SITELIBDIR}/PySide6 ${STAGEDIR}${PYTHONPREFIX_SITELIBDIR}/PySide6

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

.include <bsd.port.post.mk>
