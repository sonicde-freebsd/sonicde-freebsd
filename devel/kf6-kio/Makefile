PORTNAME=	kio
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	devel kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Network transparent access to files and data
WWW=		https://github.com/Sonic-DE/sonic-frameworks-io

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-io

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libxkbcommon.so:x11/libxkbcommon

USES=		cmake desktop-file-utils gettext-tools gl gnome kde:6 qt:6 ssl \
		xorg
USE_GL=		opengl
USE_GNOME=	libxml2 libxslt
USE_KDE=	archive bookmarks colorscheme completion config coreaddons \
		crash dbusaddons doctools guiaddons i18n iconthemes itemviews \
		jobwidgets kded service solid wallet widgetsaddons \
		windowsystem ecm:build
USE_QT=		base declarative:build tools:build
USE_XORG=	x11

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
