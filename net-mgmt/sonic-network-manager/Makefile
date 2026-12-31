PORTNAME=	sonic-network-manager
DISTVERSION=	6.8.4
CATEGORIES=	net-mgmt kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	SonicDE applet written in QML for managing network connections
WWW=		https://github.com/Sonic-DE/sonic-network-manager

LICENSE=	GPLv2+ LGPL21+
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-network-manager

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

LIB_DEPENDS+=	libQCoro6Core.so:devel/qcoro \
		libSonicLogging.so:devel/sonic-frameworks-logging \
		libnm.so:net-mgmt/networkmanager-shim \
		libqt6keychain.so:security/qtkeychain
USE_KDE+=	colorscheme completion coreaddons dbusaddons i18n jobwidgets \
		kcmutils kio kirigami-addons kirigami2 kquickcharts libplasma \
		networkmanagerqt notifications prison service solid svg \
		widgetsaddons windowsystem
USE_QT+=	declarative
USES+=		gnome ssl
USE_GNOME=	glib20
RUN_DEPENDS+=	dnsmasq>=0:dns/dnsmasq polkit>=0:sysutils/polkit
OPTIONS_DEFINE=	OPENCONNECT
OPTIONS_DEFAULT=	OPENCONNECT
OPENCONNECT_DESC=	OpenConnect VPN plugin
OPENCONNECT_LIB_DEPENDS=	libopenconnect.so:security/openconnect
OPENCONNECT_USE=	QT=webengine
OPENCONNECT_CMAKE_BOOL=	BUILD_OPENCONNECT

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
