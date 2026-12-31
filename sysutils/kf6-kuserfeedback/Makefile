PORTNAME=	kuserfeedback
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	sysutils kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Framework for collecting feedback from application users
WWW=		https://github.com/Sonic-DE/sonic-frameworks-user-feedback

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-user-feedback

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		bison cmake gl kde:6 qt:6
USE_GL=		opengl
USE_KDE=	ecm:build
USE_QT=		base declarative tools:build

CMAKE_BOOL_OFF=		ENABLE_PHP ENABLE_PHP_UNIT

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
