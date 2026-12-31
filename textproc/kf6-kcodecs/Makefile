PORTNAME=	kcodecs
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	textproc kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	String encoding library
WWW=		https://github.com/Sonic-DE/sonic-frameworks-text-codec

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-text-codec

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gperf kde:6 qt:6
USE_KDE=	ecm:build
USE_QT=		base tools:build

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
