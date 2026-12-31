PORTNAME=	print-manager
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	print kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Printer manager for KDE
WWW=		https://github.com/Sonic-DE/sonic-print-management

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-print-management

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libcups.so:print/cups \
		libpackagekitqt6.so:ports-mgmt/packagekit-qt

USES=		cmake compiler:c++11-lang gettext kde:6 pkgconfig qt:6 xorg
USE_KDE=	config configwidgets coreaddons dbusaddons i18n itemmodels \
		kcmutils kdeclarative kio kirigami-addons kirigami2 \
		notifications widgetsaddons ecm:build
# Plasma components
USE_KDE+=	libplasma
USE_QT=		base declarative
USE_XORG=	x11

USE_KDE+=	windowsystem

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

post-patch:
	${REINPLACE_CMD} '/CUPS_DATADIR/s|/usr/share/cups|${LOCALBASE}/share/cups|' ${PATCH_WRKSRC}/src/libkcups/KCupsRequest.cpp

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
