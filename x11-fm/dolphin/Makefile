PORTNAME=	dolphin
DISTVERSION=	26.12.0
PORTREVISION=	1
CATEGORIES=	x11-fm kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	KDE filemanager dolphin
WWW=		https://github.com/Sonic-DE/sonic-ecco

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-ecco

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LICENSE=	LGPL20
LICENSE_FILE=	${WRKSRC}/COPYING

LIB_DEPENDS=	libpackagekitqt6.so:ports-mgmt/packagekit-qt
RUN_DEPENDS=	${QT_PLUGINDIR}/kf6/thumbcreator/ffmpegthumbs.so:multimedia/kdemultimedia-ffmpegthumbs \
		${QT_PLUGINDIR}/kf6/thumbcreator/gsthumbnail.so:graphics/kdegraphics-thumbnailers \
		${QT_PLUGINDIR}/kf6/kio/thumbnail.so:devel/kio-extras

USES=		cmake compiler:c++11-lib desktop-file-utils gettext kde:6 qt:6 \
		xorg
USE_KDE=	activities attica auth bookmarks codecs completion config \
		configwidgets coreaddons crash dbusaddons itemmodels itemviews \
		jobwidgets kcmutils kde-cli-tools kio newstuff notifications \
		parts service solid sonnet texteditor textwidgets userfeedback \
		widgetsaddons windowsystem xmlgui doctools:build ecm:build
USE_QT=		base imageformats:run
USE_XORG=	x11

OPTIONS_DEFINE=	DOCS

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging
USE_KDE+=	colorscheme filemetadata guiaddons i18n iconthemes
USE_QT+=	declarative multimedia
RUN_DEPENDS+=	konsole>=26.12.0:x11/konsole
RUN_DEPENDS+=	kf6-kfilemetadata-plugins>=6.33.0:devel/kf6-kfilemetadata-plugins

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
