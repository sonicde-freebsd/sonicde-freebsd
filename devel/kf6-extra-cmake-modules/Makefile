PORTNAME=	extra-cmake-modules
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	devel kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Extra modules and scripts for CMake
WWW=		https://github.com/Sonic-DE/sonic-frameworks-cmake-modules

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-cmake-modules

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LICENSE=	BSD3CLAUSE
LICENSE_FILE=	${WRKSRC}/COPYING-CMAKE-SCRIPTS

USES=		cmake:testing kde:6 shebangfix python:build

SHEBANG_FILES=	kde-modules/kde-git-commit-hooks/json-schema.py
INSTALL_TARGET=	install # does not have install/strip target

DOCSDIR=	${PREFIX}/share/doc/ECM
NO_ARCH=	yes

SPHINX_DEP=	sphinx-build:textproc/py-sphinx
## options

OPTIONS_DEFINE=		DOCS HELP MANPAGES
OPTIONS_DEFAULT=	HELP MANPAGES

DOCS_BUILD_DEPENDS=	${SPHINX_DEP}
DOCS_CMAKE_BOOL=	BUILD_HTML_DOCS

HELP_DESC=		Generate QtHelp documentation for installed modules
HELP_BUILD_DEPENDS=	${SPHINX_DEP}
HELP_BINARY_ALIAS=	qcollectiongenerator=${LOCALBASE}/libexec/qt6/qhelpgenerator
HELP_USES=		qt:6
HELP_USE=		QT=sqldriver-sqlite:build,tools:build
HELP_CMAKE_BOOL=	BUILD_QTHELP_DOCS

MANPAGES_BUILD_DEPENDS=	${SPHINX_DEP}
MANPAGES_CMAKE_BOOL=	BUILD_MAN_DOCS

TESTING_UNSAFE=		requires reuse-tool port

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	105:sonic-stage-dirs 855:sonic-plist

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
