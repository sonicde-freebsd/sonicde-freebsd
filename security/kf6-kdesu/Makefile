PORTNAME=	kdesu
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	security kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	User interface for running shell commands with root privileges
WWW=		https://github.com/Sonic-DE/sonic-frameworks-root-shell

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-root-shell

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext-tools gl kde:6 qt:6 xorg
USE_GL=		opengl
USE_KDE=	config coreaddons i18n pty ecm:build
USE_QT=		base declarative:build
USE_XORG=	ice sm x11 xext

OPTIONS_DEFAULT=	SU
OPTIONS_RADIO=		BACKEND
OPTIONS_RADIO_BACKEND=	SU SUDO DOAS

SU_DESC=	Using su as default
SUDO_DESC=	Use sudo instead of su
DOAS_DESC=	Use doas instead of su and sudo

SUDO_CMAKE_BOOL=	KDESU_USE_SUDO_DEFAULT
SUDO_BUILD_DEPENDS=	${SUDO_DEPENDS}
SUDO_USES=		sudo

DOAS_CMAKE_BOOL=	KDESU_USE_DOAS_DEFAULT
DOAS_BUILD_DEPENDS=	doas:security/doas
DOAS_RUN_DEPENDS=	doas:security/doas

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
