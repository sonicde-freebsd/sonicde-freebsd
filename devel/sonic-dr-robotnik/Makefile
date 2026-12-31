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
_USES_stage+=	105:sonic-stage-dirs 855:sonic-plist

sonic-stage-dirs:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . -type d > ${WRKDIR}/sonic.dirs
	@LC_ALL=C ${SORT} -o ${WRKDIR}/sonic.dirs ${WRKDIR}/sonic.dirs

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} > ${WRKDIR}/sonic.plist
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . -type d -empty > ${WRKDIR}/sonic.empty
	@LC_ALL=C ${SORT} -o ${WRKDIR}/sonic.empty ${WRKDIR}/sonic.empty
	@LC_ALL=C comm -13 ${WRKDIR}/sonic.dirs ${WRKDIR}/sonic.empty | \
		${SED} 's,^\./,@dir ,' >> ${WRKDIR}/sonic.plist
	@test -s ${WRKDIR}/sonic.plist
	@cat ${WRKDIR}/sonic.plist >> ${TMPPLIST}

.include <bsd.port.mk>
