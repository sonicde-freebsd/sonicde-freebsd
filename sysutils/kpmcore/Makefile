PORTNAME=	kpmcore
DISTVERSION=	26.12.0
PORTREVISION=	1
CATEGORIES=	sysutils kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	KDE Partition Manager core library
WWW=		https://github.com/Sonic-DE/sonic-partition-manager-core

LICENSE=	GPLv3

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-partition-manager-core

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libpolkit-qt6-core-1.so:sysutils/polkit-qt-1@qt6

USES=		cmake gettext kde:6 qt:6
USE_KDE=	coreaddons i18n widgetsaddons ecm:build
USE_QT=		base

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
