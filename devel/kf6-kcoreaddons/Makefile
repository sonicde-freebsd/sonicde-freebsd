PORTNAME=	kcoreaddons
DISTVERSION=	6.33.0
PORTREVISION=	1
CATEGORIES=	devel kde
PKGNAMEPREFIX=	kf6-

MAINTAINER=	ports@FreeBSD.org
COMMENT=	Qt addon library with a collection of non-GUI utilities
WWW=		https://github.com/Sonic-DE/sonic-frameworks-core-addons

LICENSE=	LGPL20 LGPL3
LICENSE_COMB=	multi

USE_GITHUB=	yes
GH_ACCOUNT=	Sonic-DE
GH_PROJECT=	sonic-frameworks-core-addons

PKG_NOTES+=	implementation
PKG_NOTE_implementation=	SonicDE

USES=		cmake gl kde:6 qt:6 shared-mime-info
USE_GL=		opengl
USE_KDE=	ecm:build
USE_QT=		base declarative tools:build

# Requires PySide and Shiboken.
CMAKE_OFF=	BUILD_PYTHON_BINDINGS

OPTIONS_DEFINE=		INOTIFY
OPTIONS_DEFAULT=	INOTIFY

INOTIFY_DESC=		Filesystem alteration notifications using inotify
INOTIFY_USES=		inotify
INOTIFY_CMAKE_BOOL_OFF=	CMAKE_DISABLE_FIND_PACKAGE_INOTIFY

# Track the payload after manpage compression, before framework-owned files.
_USES_stage+=	855:sonic-plist

.include <bsd.port.mk>

sonic-plist:
	@cd ${STAGEDIR}${PREFIX} && ${FIND} . \( -type f -o -type l \) \
		-print > ${WRKDIR}/sonic.files
	@test -s ${WRKDIR}/sonic.files
	@${SED} 's,^\./,,' ${WRKDIR}/sonic.files | LC_ALL=C ${SORT} >> ${TMPPLIST}
