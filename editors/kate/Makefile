PORTNAME=	kate
DISTVERSION=	26.12.0
PORTREVISION=	1
CATEGORIES=	editors kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Basic editor framework for the KDE system
WWW=		https://github.com/Sonic-DE/sonic-text-editor

LICENSE=	CC0-1.0 GFDL GPLv2+ GPLv3+ LGPL20+ MIT PD
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-text-editor

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

BUILD_DEPENDS=	${LOCALBASE}/share/xsl/docbook/html/docbook.xsl:textproc/docbook-xsl \
		docbook-xml>0:textproc/docbook-xml
LIB_DEPENDS=	libqt6keychain.so:security/qtkeychain

USES=		cmake compiler:c++11-lang desktop-file-utils gettext kde:6 \
		pkgconfig qt:6 xorg
USE_KDE=	archive config coreaddons crash dbusaddons guiaddons i18n \
		iconthemes newstuff texteditor userfeedback widgetsaddons \
		windowsystem doctools:build ecm:build
USE_QT=		base
USE_XORG=	x11

OPTIONS_DEFINE=	DOCS

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging
USE_QT+=	sqldriver-sqlite:run

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

post-patch:
	${REINPLACE_CMD} "s,/bin/bash,/bin/sh," ${WRKSRC}/apps/lib/exec_inspect.sh

post-install:
	@${MKDIR} ${STAGEDIR}${PREFIX}/share/doc/sonic-text-editor
	${INSTALL_DATA} ${WRKSRC}/LICENSES/MIT.txt \
		${WRKSRC}/3rdparty/rbql/rbql-LICENSE ${FILESDIR}/NOTICES.txt \
		${STAGEDIR}${PREFIX}/share/doc/sonic-text-editor/

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
