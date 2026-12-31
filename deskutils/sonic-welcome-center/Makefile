PORTNAME=	sonic-welcome-center
DISTVERSION=	6.8.4
CATEGORIES=	deskutils kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	A friendly onboarding wizard for SonicDE
WWW=		https://github.com/Sonic-DE/sonic-welcome-center

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-welcome-center

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

USE_KDE+=	config configwidgets coreaddons crash dbusaddons globalaccel \
		i18n jobwidgets kcmutils kio kirigami-addons kirigami2 \
		libplasma newstuff service svg windowsystem
USE_QT+=	declarative svg

USE_KDE+=	notifications userfeedback
RUN_DEPENDS+=	sonic-network-manager>=6.8.4:net-mgmt/sonic-network-manager

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
