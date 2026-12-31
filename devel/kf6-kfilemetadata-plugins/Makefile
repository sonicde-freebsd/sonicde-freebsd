PORTNAME=	kfilemetadata
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	devel kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Additional file metadata extractors for SonicDE
WWW=		https://github.com/Sonic-DE/sonic-frameworks-file-metadata

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-file-metadata

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE
PKGNAMESUFFIX=	-plugins

LIB_DEPENDS=	libtag.so:audio/taglib libpoppler-qt6.so:graphics/poppler-qt6 \
		libpoppler.so:graphics/poppler libavutil.so:multimedia/ffmpeg \
		libepub.so:textproc/ebook-tools libexiv2.so:graphics/exiv2 \
		libQMobipocket6.so:graphics/kdegraphics-mobipocket

USES=		cmake gettext-tools gl kde:6 pkgconfig qt:6
USE_GL=		opengl
USE_KDE=	archive codecs config coreaddons i18n ecm:build
USE_QT=		base declarative:build

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging
USE_KDE+=	filemetadata
# Keep the common extractors and taglib writer in the core package.
EXTRACTORS=	epub exiv2 ffmpeg mobi poppler
.for name in ${EXTRACTORS}
PLIST_FILES+=	${QT_PLUGINDIR_REL}/kf6/kfilemetadata/kfilemetadata_${name}extractor.so
.endfor

do-install:
	@${MKDIR} ${STAGEDIR}${PREFIX}/${QT_PLUGINDIR_REL}/kf6/kfilemetadata
.for name in ${EXTRACTORS}
	${INSTALL_LIB} ${BUILD_WRKSRC}/bin/kf6/kfilemetadata/kfilemetadata_${name}extractor.so \
		${STAGEDIR}${PREFIX}/${QT_PLUGINDIR_REL}/kf6/kfilemetadata/
.endfor

.include <bsd.port.mk>
