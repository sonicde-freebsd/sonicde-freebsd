PORTNAME=	keditbookmarks
DISTVERSION=	26.12.0
PORTREVISION=	1
CATEGORIES=	deskutils kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Bookmark Organizer and Editor
WWW=		https://github.com/Sonic-DE/sonic-frameworks-bookmarks-edit

LICENSE=	BSD2CLAUSE GFDL GPLv2 LGPL20
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-bookmarks-edit

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake compiler:c++11-lang gettext kde:6 qt:6 xorg
USE_KDE=	auth bookmarks codecs completion config configwidgets \
		coreaddons i18n iconthemes jobwidgets kio parts service solid \
		sonnet textwidgets widgetsaddons windowsystem xmlgui ecm:build
USE_QT=		base
USE_XORG=	x11

OPTIONS_DEFINE=	DOCS

USE_KDE+=	crash

USE_KDE+=	doctools:build

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
