PORTNAME=	plasma-sdk
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	devel kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Applications useful for Plasma development
WWW=		https://github.com/Sonic-DE/sonic-theme-sdk

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-theme-sdk

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext gl kde:6 qt:6 xorg
USE_KDE=	archive colorscheme completion config configwidgets coreaddons \
		dbusaddons doctools i18n iconthemes itemmodels jobwidgets kio \
		kirigami2 libplasma package parts service solid svg \
		syntaxhighlighting texteditor widgetsaddons windowsystem \
		xmlgui ecm:build
USE_QT=		base declarative svg
USE_XORG=	x11
USE_GL=		gl opengl

USE_KDE+=	crash

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
