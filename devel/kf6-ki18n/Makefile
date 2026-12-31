PORTNAME=	ki18n
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	devel kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Advanced internationalization framework
WWW=		https://github.com/Sonic-DE/sonic-frameworks-internationalization

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-internationalization

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

BUILD_DEPENDS=	iso-codes>=0:misc/iso-codes
RUN_DEPENDS=	iso-codes>=0:misc/iso-codes

USES=		cmake gettext gl kde:6 pkgconfig qt:6
USE_GL=		opengl
USE_KDE=	ecm:build
USE_QT=		base declarative

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
