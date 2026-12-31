PORTNAME=	pyside6
DISTVERSION=	6.12.1
PORTREVISION=	1
CATEGORIES=	devel kde
PKGNAMEPREFIX=	${PYTHON_PKGNAMEPREFIX}
PKGNAMESUFFIX=	-tools

MAINTAINER=	ports@FreeBSD.org
COMMENT=	PySide6 development tools
WWW=		https://github.com/Sonic-DE/sonic-pyside

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-pyside

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LICENSE=	BSD3CLAUSE GPLv2
LICENSE_COMB=	multi

LIB_DEPENDS=	libshiboken6.abi${PYTHON_MAJOR_VER}.so:devel/shiboken6@${PY_FLAVOR} \
		libpyside6.abi${PYTHON_MAJOR_VER}.so:devel/pyside6@${PY_FLAVOR} \
		libxkbcommon.so:x11/libxkbcommon libzstd.so:archivers/zstd

USES=		cmake gl llvm:lib,21,noexport python qt:6 shebangfix
USE_GL=		opengl
USE_PYTHON=	flavors
USE_QT=		base declarative languageserver quick3d shadertools tools

SHEBANG_FILES=	pyside_tool.py qtpy2cpp_lib/tests/baseline/basic_test.py

# Starting with PySide 6.10.0, the includes are installed in ${PREFIX}/PySide6,
# so this seems like a good home for the binaries, as well.
CMAKE_INSTALL_PREFIX=	${PREFIX}/${PYSIDE6_RELNAME}

WRKSRC_SUBDIR=	sources/pyside-tools

PYSIDE6_RELNAME=	PySide6
PYSIDE6_BINDIR_REL=	${PYSIDE6_RELNAME}/bin

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	105:sonic-stage-dirs 855:sonic-plist

post-install:
# These directories contain templates that should not be byte-compiled.
# Temporarily relocate them to avoid errors.
	@${MV} ${STAGEDIR}${PREFIX}/${PYSIDE6_BINDIR_REL}/deploy_lib/android/recipes ${WRKDIR}

.for d in deploy_lib project_lib qtpy2cpp_lib
	${PYTHON_CMD} ${PYTHON_LIBDIR}/compileall.py -f -d ${PREFIX}/${PYSIDE6_BINDIR_REL}/${d} ${STAGEDIR}${PREFIX}/${PYSIDE6_BINDIR_REL}/${d}
	${PYTHON_CMD} -O ${PYTHON_LIBDIR}/compileall.py -f -d ${PREFIX}/${PYSIDE6_BINDIR_REL}/${d} ${STAGEDIR}${PREFIX}/${PYSIDE6_BINDIR_REL}/${d}
.endfor

# Move the aforementioned templates back into STAGEDIR after the byte-compiling
# operation has finished.
	@${MV} ${WRKDIR}/recipes ${STAGEDIR}${PREFIX}/${PYSIDE6_BINDIR_REL}/deploy_lib/android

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
