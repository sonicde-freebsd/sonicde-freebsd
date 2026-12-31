PORTNAME=	kirigami-addons
DISTVERSION=	1.13.1
PORTREVISION=	1
CATEGORIES=	x11-toolkits kde
PKGNAMESUFFIX=	-qt6

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Additional set of visual components for Kirigami framework
WWW=		https://github.com/Sonic-DE/sonic-frameworks-quick-ui-addons

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-quick-ui-addons

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LICENSE=	LGPL20

BUILD_DEPENDS=	${LOCALBASE}/include/vulkan/vulkan.h:graphics/vulkan-headers

USES=		cmake gettext-tools gl kde:6 qt:6
USE_GL=		opengl
USE_KDE=	colorscheme config coreaddons crash globalaccel guiaddons i18n \
		iconthemes kirigami2 ecm:build
USE_QT=		base declarative

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
