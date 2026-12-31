PORTNAME=	kdnssd
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	dns kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Network service discovery using Zeroconf
WWW=		https://github.com/Sonic-DE/sonic-frameworks-zeroconf

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-zeroconf

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gl kde:6 qt:6
USE_GL=		opengl
USE_KDE=	ecm:build
USE_QT=		base tools:build

OPTIONS_DEFAULT=	AVAHI
OPTIONS_RADIO=		ZEROCONF
OPTIONS_RADIO_ZEROCONF=	AVAHI MDNSRESPONDER
ZEROCONF_DESC=		Zeroconf (Bonjour) support

AVAHI_BUILD_DEPENDS=	${LOCALBASE}/include/avahi-common/defs.h:net/avahi-app
AVAHI_CMAKE_BOOL_OFF=	CMAKE_DISABLE_FIND_PACKAGE_Avahi

# libdns_sd.so is also provided by avahi-libdns.
# Add BUILD_DEPENDS to uniquely select mDNSResponder.
MDNSRESPONDER_BUILD_DEPENDS=	${LOCALBASE}/include/dns_sd.h:net/mDNSResponder
MDNSRESPONDER_LIB_DEPENDS=	libdns_sd.so:net/mDNSResponder
MDNSRESPONDER_CMAKE_BOOL_OFF=	CMAKE_DISABLE_FIND_PACKAGE_DNSSD

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
