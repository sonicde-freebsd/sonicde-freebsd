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
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
