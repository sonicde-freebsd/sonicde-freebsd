PORTNAME=	kiconthemes
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	x11-themes kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Icon GUI utilities
WWW=		https://github.com/Sonic-DE/sonic-frameworks-icon-themes

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-icon-themes

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

LIB_DEPENDS=	libKF6BreezeIcons.so:x11-themes/kf6-breeze-icons \
		libxkbcommon.so:x11/libxkbcommon

USES=		cmake gettext-tools gl kde:6 qt:6
USE_GL=		opengl
USE_KDE=	archive colorscheme config i18n widgetsaddons \
		ecm:build
USE_QT=		base declarative svg tools:build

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
