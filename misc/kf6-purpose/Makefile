PORTNAME=	purpose
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	misc kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Offers available actions for a specific purpose
WWW=		https://github.com/Sonic-DE/sonic-frameworks-purpose

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-purpose

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

BUILD_DEPENDS=	accounts-qml-module>=0.7_5:sysutils/accounts-qml-module
LIB_DEPENDS=	libkaccounts6.so:net-im/kaccounts-integration
RUN_DEPENDS=	accounts-qml-module>=0.7_5:sysutils/accounts-qml-module

USES=		cmake gettext-tools gl gnome kde:6 qt:6 xorg
USE_GL=		opengl
USE_GNOME=	intltool
USE_KDE=	config coreaddons i18n itemmodels kcmutils kio kirigami2 \
		notifications prison service ecm:build
USE_QT=		base declarative
USE_XORG=	x11

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
