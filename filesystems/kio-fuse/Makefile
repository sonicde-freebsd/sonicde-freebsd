PORTNAME=	kio-fuse
DISTVERSION=	6.0.0
PORTREVISION=	2
CATEGORIES=	filesystems kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	FUSE Interface for KIO
WWW=		https://github.com/Sonic-DE/sonic-frameworks-io-fuse

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-io-fuse

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LICENSE=	GPLv3+
LICENSE_FILE=	${WRKSRC}/LICENSES/GPL-3.0-or-later.txt

USES=		cmake compiler:c++17-lang fuse:3 kde:6 pkgconfig qt:6
USE_KDE=	coreaddons kio ecm:build
USE_QT=		base declarative

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
