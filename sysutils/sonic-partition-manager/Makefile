PORTNAME=	sonic-partition-manager
DISTVERSION=	26.12.0
CATEGORIES=	sysutils kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	A SonicDE utility that allows you to manage disks, partitions, and file systems
WWW=		https://github.com/Sonic-DE/sonic-partition-manager

LICENSE=	GPLv2+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-partition-manager

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

LIB_DEPENDS+=	libkpmcore.so:sysutils/kpmcore \
		libpolkit-qt6-core-1.so:sysutils/polkit-qt-1@qt6
USE_KDE+=	config configwidgets coreaddons crash dbusaddons i18n \
		jobwidgets kio widgetsaddons windowsystem xmlgui

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}

.include <bsd.port.mk>
