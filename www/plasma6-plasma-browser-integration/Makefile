PORTNAME=	plasma-browser-integration
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	www kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Components necessary to integrate browsers into the Plasma Desktop
WWW=		https://github.com/Sonic-DE/sonic-browser-integration

LICENSE=	GPLv2+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-browser-integration

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext gl kde:6 qt:6
USE_KDE=	activities config coreaddons crash dbusaddons filemetadata \
		i18n itemmodels jobwidgets kio notifications plasma-workspace \
		purpose runner service statusnotifieritem ecm:build
USE_GL=		gl opengl
USE_QT=		base declarative

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

post-patch:
	${REINPLACE_CMD} "/^add_subdirectory(flatpak-integrator)/d" ${WRKSRC}/CMakeLists.txt

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
