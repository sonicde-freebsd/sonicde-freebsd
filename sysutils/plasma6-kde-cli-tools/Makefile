PORTNAME=	kde-cli-tools
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	sysutils kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Tools based on KDE Frameworks to better interact with the system
WWW=		https://github.com/Sonic-DE/sonic-terminal-tools

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-terminal-tools

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libxkbcommon.so:x11/libxkbcommon

USES=		cmake desktop-file-utils gettext gl kde:6 qt:6 xorg
USE_GL=		gl opengl
USE_XORG=	x11
USE_KDE=	colorscheme completion config configwidgets coreaddons \
		doctools i18n iconthemes jobwidgets kcmutils kdesu kio parts \
		pty service solid widgetsaddons windowsystem xmlgui ecm:build
USE_QT=		base declarative svg

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
