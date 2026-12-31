PORTNAME=	systemsettings
DISTVERSION=	6.8.4
PORTREVISION=	1
CATEGORIES=	sysutils kde
PKGNAMEPREFIX=	plasma6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Control center to configure your Plasma Desktop
WWW=		https://github.com/Sonic-DE/sonic-system-settings

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-system-settings

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

RUN_DEPENDS=	accountsservice>0:sysutils/accountsservice

USES=		cmake gettext gl kde:6 qt:6 xorg
USE_GL=		gl opengl
USE_KDE=	activities auth colorscheme completion config configwidgets \
		coreaddons crash dbusaddons doctools guiaddons i18n iconthemes \
		itemmodels itemviews jobwidgets kcmutils kio kirigami2 package \
		plasma-workspace runner service solid widgetsaddons \
		windowsystem xmlgui ecm:build
USE_QT=		base declarative
USE_XORG=	x11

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
