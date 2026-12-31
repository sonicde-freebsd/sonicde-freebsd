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
_USES_stage+=	105:sonic-stage-dirs 855:sonic-plist

post-patch:
	${REINPLACE_CMD} '/CUPS_DATADIR/s|/usr/share/cups|${LOCALBASE}/share/cups|' ${PATCH_WRKSRC}/src/libkcups/KCupsRequest.cpp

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
