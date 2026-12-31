PORTNAME=	ktexteditor
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	devel kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Full text editor component
WWW=		https://github.com/Sonic-DE/sonic-frameworks-text-editor

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-text-editor

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libeditorconfig.so:editors/editorconfig-core-c

USES=		cmake gettext-tools gl kde:6 qt:6 xorg
USE_GL=		opengl
USE_KDE=	archive auth codecs colorscheme completion config guiaddons \
		i18n itemviews kio parts sonnet syntaxhighlighting ecm:build
USE_QT=		base declarative multimedia speech
USE_XORG=	x11

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
