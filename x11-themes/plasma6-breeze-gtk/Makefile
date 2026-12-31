PORTNAME=	breeze-gtk
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	x11-themes kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Breeze widget theme for GTK 2 and 3
WWW=		https://github.com/Sonic-DE/sonic-silver-gtk

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-silver-gtk

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

BUILD_DEPENDS=	${PYTHON_PKGNAMEPREFIX}pycairo>0:graphics/py-pycairo@${PY_FLAVOR} \
		sassc:textproc/sassc
RUN_DEPENDS=	${PYTHON_PKGNAMEPREFIX}pycairo>0:graphics/py-pycairo@${PY_FLAVOR}

USES=		cmake kde:6 python qt:6
USE_KDE=	ecm:build
USE_QT=		base

CMAKE_ARGS=	-DPython3_EXECUTABLE:PATH=${PYTHON_CMD}

BINARY_ALIAS=	python3=${PYTHON_CMD}
NO_ARCH=	yes

BUILD_DEPENDS+=	sonic-silver>=6.8.4:x11-themes/sonic-silver
RUN_DEPENDS+=	sonic-silver>=6.8.4:x11-themes/sonic-silver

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
