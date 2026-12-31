PORTNAME=	kwalletmanager
DISTVERSION=	26.12.0
PORTREVISION=	1
CATEGORIES=	security kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Password manager for KDE
WWW=		https://github.com/Sonic-DE/sonic-keyring-manager

LICENSE=	GFDL GPLv2+ LGPL20+
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-keyring-manager

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake compiler:c++11-lang desktop-file-utils gettext kde:6 \
		qt:6 xorg
USE_KDE=	archive auth codecs config configwidgets coreaddons crash \
		dbusaddons doctools i18n iconthemes itemmodels itemviews \
		jobwidgets kcmutils kio notifications service \
		statusnotifieritem wallet widgetsaddons windowsystem xmlgui \
		ecm:build
USE_QT=		base
USE_XORG=	x11

OPTIONS_DEFINE=	DOCS

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
