# Maintainer: @Konfekt at https://github.com/Konfekt/win-bash-xclip-xsel
pkgname=win-bash-xclip-xsel
pkgver=0.0.1
pkgrel=1
pkgdesc="WSL/Git-Bash binding to xclip and xsel"
arch=('any')
url="https://github.com/Konfekt/win-bash-xclip-xsel"
license=('Unlicense')
makedepends=('git')
provides=('xclip' 'xsel')
conflicts=('xclip' 'xsel')
source=("git+https://github.com/Konfekt/${pkgname}.git")
sha256sums=('SKIP')


package() {
	install -Dm755 "${srcdir}/${pkgname}/clip.sh" "${pkgdir}/usr/bin/xclip"
	install -Dm755 "${srcdir}/${pkgname}/clip.sh" "${pkgdir}/usr/bin/xsel"
}
