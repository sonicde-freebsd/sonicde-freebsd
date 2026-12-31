PORTNAME=	kholidays
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	net kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Dates for holidays and other special events
WWW=		https://github.com/Sonic-DE/sonic-frameworks-holidays

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-holidays

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		bison cmake kde:6 qt:6
USE_KDE=	ecm:build
USE_QT=		base declarative tools:build

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging
BUILD_DEPENDS+=	${LOCALBASE}/include/flex/FlexLexer.h:textproc/flex

CMAKE_ARGS+=	-DFLEX_INCLUDE_DIR=${LOCALBASE}/include/flex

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
