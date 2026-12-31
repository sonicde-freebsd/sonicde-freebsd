PORTNAME=	qca
DISTVERSION=	2.3.12
PORTREVISION=	2
CATEGORIES=	devel kde
PKGNAMESUFFIX=	-${FLAVOR}

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Cross-platform crypto API for Qt 6
WWW=		https://github.com/Sonic-DE/sonic-crypto-library

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-crypto-library

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LICENSE=	LGPL21
LICENSE_FILE=	${WRKSRC}/COPYING

BUILD_DEPENDS=	${LOCALBASE}/share/certs/ca-root-nss.crt:security/ca_root_nss
RUN_DEPENDS=	${LOCALBASE}/share/certs/ca-root-nss.crt:security/ca_root_nss

FLAVORS=	qt6
FLAVOR?=	qt6

.if ${FLAVOR} == qt5
.endif

USES=		cmake:testing compiler:c++20-lang localbase:ldflags pkgconfig \
		qt:${FLAVOR:S/qt//}
USE_LDCONFIG=	yes
_USE_QT_qt6=	5compat base
USE_QT=		${_USE_QT_${FLAVOR}}

CMAKE_ARGS=	-DBUILD_PLUGINS=none \
		-DPKGCONFIG_INSTALL_PREFIX=${PREFIX}/libdata/pkgconfig \
		-DQCA_FEATURE_INSTALL_DIR=${QT_MKSPECDIR}/features \
		-DQCA_SUFFIX=${FLAVOR} -D${FLAVOR:tu}:BOOL=TRUE
CMAKE_OFF=	BUILD_TESTS
CMAKE_TESTING_ON=	BUILD_TESTS

CONFIGURE_ENV=	QC_CERTSTORE_PATH=${LOCALBASE}/share/certs/ca-root-nss.crt

OPTIONS_DEFINE=	BOTAN GCRYPT GNUPG LOGGER NSS OPENSSL PKCS11 SASL SOFTSTORE
OPTIONS_DEFAULT=GNUPG OPENSSL

BOTAN_DESC=		Build with Botan crypto library
BOTAN_LIB_DEPENDS=	libbotan-3.so:security/botan3
BOTAN_CMAKE_ON=		-DWITH_botan_PLUGIN=yes

GCRYPT_LIB_DEPENDS=	libgcrypt.so:security/libgcrypt
GCRYPT_CMAKE_ON=	-DWITH_gcrypt_PLUGIN=yes

GNUPG_RUN_DEPENDS=	gpg2:security/gnupg
GNUPG_CMAKE_ON=		-DWITH_gnupg_PLUGIN=yes

LOGGER_DESC=		Simple logger writer
LOGGER_CMAKE_ON=	-DWITH_logger_PLUGIN=yes

NSS_LIB_DEPENDS=	libnspr4.so:devel/nspr libnss3.so:security/nss
NSS_CMAKE_ON=		-DWITH_nss_PLUGIN=yes

OPENSSL_USES=		ssl
OPENSSL_CMAKE_ON=	-DWITH_ossl_PLUGIN=yes

PKCS11_DESC=		Smartcard integration
PKCS11_LIB_DEPENDS=	libpkcs11-helper.so:security/pkcs11-helper
PKCS11_CMAKE_ON=	-DWITH_pkcs11_PLUGIN=yes
PKCS11_IMPLIES=		OPENSSL

SASL_LIB_DEPENDS=	libsasl2.so:security/cyrus-sasl2
SASL_CMAKE_ON=		-DWITH_cyrus-sasl_PLUGIN=yes

SOFTSTORE_DESC=		Simple persistent certificate store
SOFTSTORE_CMAKE_ON=	-DWITH_softstore_PLUGIN=yes

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	105:sonic-stage-dirs 855:sonic-plist

sonic-stage-dirs:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . -type d > ${WRKDIR}/sonic.dirs
	@LC_ALL=C ${SORT} -o ${WRKDIR}/sonic.dirs ${WRKDIR}/sonic.dirs

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} > ${WRKDIR}/sonic.plist
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . -type d -empty > ${WRKDIR}/sonic.empty
	@LC_ALL=C ${SORT} -o ${WRKDIR}/sonic.empty ${WRKDIR}/sonic.empty
	@LC_ALL=C comm -13 ${WRKDIR}/sonic.dirs ${WRKDIR}/sonic.empty | \
		${SED} 's,^\./,@dir ,' >> ${WRKDIR}/sonic.plist
	@test -s ${WRKDIR}/sonic.plist
	@cat ${WRKDIR}/sonic.plist >> ${TMPPLIST}

.include <bsd.port.mk>
