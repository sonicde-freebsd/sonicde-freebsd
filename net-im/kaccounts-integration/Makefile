PORTNAME=	kaccounts-integration
DISTVERSION=	26.12.0
PORTREVISION=	1
CATEGORIES=	net-im kde

MAINTAINER=	ports@FreeBSD.org
COMMENT=	System to administer web accounts for SonicDE
WWW=		https://github.com/Sonic-DE/sonic-accounts-integration

LICENSE=	GPLv2+

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-accounts-integration

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libQCoro6Core.so:devel/qcoro \
		libaccounts-qt6.so:net-im/libaccounts-qt \
		libsignon-qt6.so:sysutils/signond

USES=		cmake compiler:c++11-lang gettext-tools kde:6 pkgconfig qt:6
USE_KDE=	config coreaddons dbusaddons i18n kcmutils kdeclarative kio \
		service wallet ecm:build package:build iconthemes:run
USE_QT=		base declarative

LIB_DEPENDS+=	libSonicLogging.so:devel/sonic-frameworks-logging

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
