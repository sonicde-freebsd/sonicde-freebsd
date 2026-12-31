PORTNAME=	kgamma
DISTVERSION=	6.8.4
CATEGORIES=	x11 kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Adjust gamma settings
WWW=		https://github.com/Sonic-DE/sonic-gamma

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-gamma

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext gl kde:6 qt:6 xorg
USE_GL=		gl opengl
USE_KDE=	colorscheme config configwidgets coreaddons doctools i18n \
		kcmutils kdeclarative widgetsaddons ecm:build
USE_QT=		base
USE_XORG=	ice sm x11 xext xxf86vm

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
