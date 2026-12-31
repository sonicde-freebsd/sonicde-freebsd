PORTNAME=	kmenuedit
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	sysutils kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Menu Editor for Plasma Workspaces
WWW=		https://github.com/Sonic-DE/sonic-launcher-menu-edit

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-launcher-menu-edit

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext gl kde:6 qt:6 xorg
USE_XORG=	x11
USE_KDE=	colorscheme completion config configwidgets coreaddons \
		dbusaddons doctools globalaccel i18n iconthemes itemviews \
		jobwidgets kio service solid sonnet widgetsaddons windowsystem \
		xmlgui ecm:build
USE_GL=		gl opengl
USE_QT=		base

USE_KDE+=	crash

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
