PORTNAME=	shiboken6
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

BUILD_DEPENDS=	${PYTHON_PKGNAMEPREFIX}shiboken6-tools>=6.12.1:devel/shiboken6-tools@${PY_FLAVOR}

USES=		cmake compiler:c++17-lang python qt:6
USE_LDCONFIG=	${PREFIX}/${PORTNAME}
USE_PYTHON=	flavors

CMAKE_ARGS=	-DCMAKE_CXX_STANDARD_LIBRARIES=-lexecinfo \
		-DUSE_PYTHON_VERSION=${PYTHON_VER} -DBUILD_TESTS:BOOL=false

WRKSRC_SUBDIR=	sources/shiboken6

OPTIONS_DEFINE=		NUMPY
OPTIONS_DEFAULT=	NUMPY

NUMPY_BUILD_DEPENDS=	${PYTHON_PKGNAMEPREFIX}numpy>=1.16:math/py-numpy@${PY_FLAVOR}
NUMPY_RUN_DEPENDS=	${PYTHON_PKGNAMEPREFIX}numpy>=1.16:math/py-numpy@${PY_FLAVOR}
NUMPY_CMAKE_OFF=	-DNUMPY_INCLUDE_DIR:PATH=
NUMPY_CMAKE_ON=		-DNUMPY_INCLUDE_DIR:PATH="${PYTHON_SITELIBDIR}/numpy/_core/include"

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	105:sonic-stage-dirs 855:sonic-plist

post-install:
	${RM} ${STAGEDIR}${PREFIX}/bin/shiboken_tool.py
	${PYTHON_CMD} ${PYTHON_LIBDIR}/compileall.py -f -d ${PYTHONPREFIX_SITELIBDIR}/${PORTNAME} ${STAGEDIR}${PYTHONPREFIX_SITELIBDIR}/${PORTNAME}
	${PYTHON_CMD} -O ${PYTHON_LIBDIR}/compileall.py -f -d ${PYTHONPREFIX_SITELIBDIR}/${PORTNAME} ${STAGEDIR}${PYTHONPREFIX_SITELIBDIR}/${PORTNAME}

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
