PORTNAME=	knewstuff
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	devel kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Framework for downloading and sharing additional application data
WWW=		https://github.com/Sonic-DE/sonic-frameworks-addons-downloader

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-addons-downloader

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext-tools gl kde:6 qt:6
USE_GL=		opengl
USE_KDE=	archive attica config coreaddons i18n package syndication \
		widgetsaddons ecm:build kirigami2:run
USE_QT=		base declarative tools:build

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
