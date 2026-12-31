PORTNAME=	kwallet-pam
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	security kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	PAM Integration with KWallet - Unlock KWallet when you login
WWW=		https://github.com/Sonic-DE/sonic-frameworks-keyring-pam

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-keyring-pam

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libgcrypt.so:security/libgcrypt \
		libgpg-error.so:security/libgpg-error

USES=		cmake kde:6 pkgconfig qt:6
USE_KDE=	wallet ecm:build
USE_QT=		# dummy

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

post-patch:
	@${REINPLACE_CMD} -e 's,socat,nc,' ${WRKSRC}/CMakeLists.txt

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
