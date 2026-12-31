PORTNAME=	kde-gtk-config
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	x11-themes kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Syncs KDE settings to GTK applications
WWW=		https://github.com/Sonic-DE/sonic-gtk-theme-bridge

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-gtk-theme-bridge

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

BUILD_DEPENDS=	gsettings-desktop-schemas>=0:devel/gsettings-desktop-schemas \
		sassc:textproc/sassc
LIB_DEPENDS=	libharfbuzz.so:print/harfbuzz
RUN_DEPENDS=	gsettings-desktop-schemas>=0:devel/gsettings-desktop-schemas \
		xsettingsd:x11/xsettingsd

USES=		cmake gnome kde:6 pkgconfig qt:6
USE_GNOME=	cairo gdkpixbuf glib20 gtk30
USE_KDE=	colorscheme config coreaddons dbusaddons guiaddons \
		windowsystem ecm:build
# KDE Plasma
USE_KDE+=	decoration
USE_QT=		base svg

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging

USE_KDE+=	widgetsaddons
RUN_DEPENDS+=	plasma6-breeze-gtk>=6.8.4:x11-themes/plasma6-breeze-gtk

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
