PORTNAME=	kfilemetadata
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	devel kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Extract text and metadata from files
WWW=		https://github.com/Sonic-DE/sonic-frameworks-file-metadata

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-file-metadata

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libtag.so:audio/taglib

USES=		cmake gettext-tools gl kde:6 pkgconfig qt:6
USE_GL=		opengl
USE_KDE=	archive codecs config coreaddons i18n ecm:build
USE_QT=		base declarative:build

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging
CMAKE_ON+=	CMAKE_DISABLE_FIND_PACKAGE_Poppler \
		CMAKE_DISABLE_FIND_PACKAGE_LibExiv2 \
		CMAKE_DISABLE_FIND_PACKAGE_FFmpeg \
		CMAKE_DISABLE_FIND_PACKAGE_EPub \
		CMAKE_DISABLE_FIND_PACKAGE_QMobipocket6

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
