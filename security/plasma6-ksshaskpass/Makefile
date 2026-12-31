PORTNAME=	ksshaskpass
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	security kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	ssh-add helper that uses QtKeychain and KPasswordDialog
WWW=		https://github.com/Sonic-DE/sonic-ssh-password-prompt

LICENSE=	GPLv2+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-ssh-password-prompt

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libqt6keychain.so:security/qtkeychain

USES=		cmake gettext gl kde:6 qt:6
USE_KDE=	config coreaddons i18n widgetsaddons doctools:build ecm:build
USE_QT=		base
USE_GL=		gl opengl

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
