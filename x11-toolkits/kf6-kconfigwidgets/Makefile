PORTNAME=	kconfigwidgets
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	x11-toolkits kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Widgets for configuration dialogs
WWW=		https://github.com/Sonic-DE/sonic-frameworks-settings-ui

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-settings-ui

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext-tools gl kde:6 qt:6
USE_GL=		opengl
USE_KDE=	codecs colorscheme config coreaddons guiaddons i18n \
		widgetsaddons ecm:build
USE_QT=		base declarative:build tools:build

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
