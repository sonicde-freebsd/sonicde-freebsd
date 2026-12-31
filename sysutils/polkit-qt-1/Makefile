PORTNAME=	polkit-qt-1
DISTVERSION=	0.201.2
PORTREVISION=	2
CATEGORIES=	sysutils kde
PKGNAMESUFFIX=	-${FLAVOR}

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Qt wrapper around Polkit libraries
WWW=		https://github.com/Sonic-DE/sonic-polkit

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-polkit

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LICENSE=	LGPL21

FLAVORS=	qt6
FLAVOR?=	qt6

.if ${FLAVOR} == qt5
.endif

LIB_DEPENDS=	libpolkit-agent-1.so:sysutils/polkit

USES=		cmake compiler:c++11-lang gl gnome pkgconfig qt:${FLAVOR:C/qt//}
USE_GL=		gl opengl
USE_GNOME=	glib20
USE_QT=		${_USE_QT_${FLAVOR}}
CMAKE_OFF=	BUILD_EXAMPLES BUILD_TEST
CMAKE_ARGS=	-DQT_MAJOR_VERSION=${FLAVOR:C/qt//}
_USE_QT_qt6=	base

USE_LDCONFIG=	yes

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	105:sonic-stage-dirs 855:sonic-plist

post-patch:
	${REINPLACE_CMD} -e 's|$${LIB_DESTINATION}/pkgconfig|libdata/pkgconfig|' ${WRKSRC}/CMakeLists.txt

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
