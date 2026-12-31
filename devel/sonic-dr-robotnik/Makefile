PORTNAME=	sonic-dr-robotnik
DISTVERSION=	6.8.4
CATEGORIES=	devel kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	The SonicDE crash handler
WWW=		https://github.com/Sonic-DE/sonic-dr-robotnik

LICENSE=	GPLv2+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-dr-robotnik

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gettext kde:6 pkgconfig qt:6
USE_KDE=	ecm:build
USE_QT=		base
USE_LDCONFIG=	yes

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging \
		libpolkit-qt6-core-1.so:sysutils/polkit-qt-1@qt6
USE_KDE+=	config coreaddons crash i18n idletime jobwidgets kio \
		notifications service statusnotifieritem syntaxhighlighting \
		wallet widgetsaddons windowsystem
USE_QT+=	declarative
CMAKE_OFF+=	WITH_PYTHON_VENDORING WITH_GLOBAL_NOTIFIER \
		ENABLE_SYSTEMD_COREDUMP WITH_DRKONQI_REPORTING

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
