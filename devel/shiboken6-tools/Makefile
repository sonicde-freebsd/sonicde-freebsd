PORTNAME=	shiboken6-tools
DISTVERSION=	6.12.1
PORTREVISION=	1
CATEGORIES=	devel kde
PKGNAMEPREFIX=	${PYTHON_PKGNAMEPREFIX}

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Python binding generator for C++ libraries
WWW=		https://github.com/Sonic-DE/sonic-pyside

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-pyside

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LICENSE=	GPLv2 LGPL21 LGPL3
LICENSE_COMB=	multi

LIB_DEPENDS=	libxslt.so:textproc/libxslt

USES=		cmake compiler:c++17-lang gnome \
		llvm:lib,21,noexport python qt:6
USE_GNOME=	libxml2
USE_LDCONFIG=	${PREFIX}/${PORTNAME}
USE_PYTHON=	flavors
USE_QT=		base

CMAKE_ARGS=	-DClang_DIR:PATH="${LLVM_PREFIX}/lib/cmake/clang" -DLLVM_DIR:PATH="${LLVM_PREFIX}/lib/cmake/llvm" -DUSE_PYTHON_VERSION=${PYTHON_VER} -DBUILD_TESTS:BOOL=false
CONFIGURE_ENV=	LLVM_INSTALL_DIR="${LLVM_PREFIX}/lib/cmake/llvm"

WRKSRC_SUBDIR=	sources/shiboken6_generator

OPTIONS_DEFINE=		DOCS

DOCS_BUILD_DEPENDS=	${PYTHON_PKGNAMEPREFIX}furo>0:textproc/py-furo@${PY_FLAVOR} ${PYTHON_PKGNAMEPREFIX}myst-parser>0:textproc/py-myst-parser@${PY_FLAVOR} ${PYTHON_PKGNAMEPREFIX}sphinx>0:textproc/py-sphinx@${PY_FLAVOR} ${PYTHON_PKGNAMEPREFIX}sphinx-copybutton>0:textproc/py-sphinx-copybutton@${PY_FLAVOR} ${PYTHON_PKGNAMEPREFIX}sphinx-design>0:textproc/py-sphinx-design@${PY_FLAVOR}
DOCS_BINARY_ALIAS=	sphinx-build=sphinx-build-${PYTHON_VER}
DOCS_ALL_TARGET=	all doc

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	105:sonic-stage-dirs 855:sonic-plist

post-install:
	${RM} ${STAGEDIR}${PREFIX}/bin/shiboken_tool.py
	${PYTHON_CMD} ${PYTHON_LIBDIR}/compileall.py -f -d ${PYTHONPREFIX_SITELIBDIR}/shiboken6_generator ${STAGEDIR}${PYTHONPREFIX_SITELIBDIR}/shiboken6_generator
	${PYTHON_CMD} -O ${PYTHON_LIBDIR}/compileall.py -f -d ${PYTHONPREFIX_SITELIBDIR}/shiboken6_generator ${STAGEDIR}${PYTHONPREFIX_SITELIBDIR}/shiboken6_generator

post-install-DOCS-on:
	@${MKDIR} ${STAGEDIR}${DOCSDIR}/html
	(cd ${BUILD_WRKSRC}/doc/html; ${COPYTREE_SHARE} . ${STAGEDIR}${DOCSDIR}/html)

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
