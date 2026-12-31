PORTNAME=	solid
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	devel kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Desktop hardware abstraction
WWW=		https://github.com/Sonic-DE/sonic-frameworks-device-integration

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-device-integration

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

RUN_DEPENDS=	bsdisks:sysutils/bsdisks

USES=		bison cmake gl kde:6 qt:6
USE_GL=		opengl
USE_KDE=	ecm:build
USE_QT=		base tools:build

OPTIONS_DEFINE=	IMOBILE

IMOBILE_DESC=		Apple iPhone/iPod Touch support
IMOBILE_LIB_DEPENDS=	libimobiledevice-1.0.so:comms/libimobiledevice libplist-2.0.so:devel/libplist
IMOBILE_CMAKE_BOOL_OFF=	CMAKE_DISABLE_FIND_PACKAGE_IMobileDevice CMAKE_DISABLE_FIND_PACKAGE_PList

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
