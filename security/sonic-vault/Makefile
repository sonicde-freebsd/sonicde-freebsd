PORTNAME=	sonic-vault
DISTVERSION=	6.8.4
CATEGORIES=	security kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	SonicDE applet and services for creating encrypted vaults
WWW=		https://github.com/Sonic-DE/sonic-vault

LICENSE=	LGPL20+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-vault

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

USE_KDE+=	activities config coreaddons dbusaddons i18n itemmodels kio \
		libksysguard libplasma service
USE_QT+=	declarative

USE_KDE+=	auth codecs completion configwidgets jobwidgets networkmanagerqt \
		package solid widgetsaddons windowsystem

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
