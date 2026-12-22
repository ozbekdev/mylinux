#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="${SCRIPT_DIR}/custom-repo"
BUILD_DIR="${SCRIPT_DIR}/.aur-build"

AUR_PKGS=(
    "calamares-git"
    "paru-bin"
    "google-chrome"
    "antigravity-ide"
    "telegram-desktop-bin"
    "chatgpt-desktop"
    "claude-desktop"
    "visual-studio-code-bin"
    "yandex-music-bin"
)

cleanup() {
    rm -rf "${BUILD_DIR}"
}
trap cleanup EXIT

mkdir -p "${REPO_DIR}" "${BUILD_DIR}"

for pkg in "${AUR_PKGS[@]}"; do
    if compgen -G "${REPO_DIR}/${pkg}-*.pkg.tar.zst" > /dev/null; then
        echo "==> ${pkg} already built in ${REPO_DIR}, skipping build."
        sed -i "s/^# ${pkg}$/${pkg}/" "${SCRIPT_DIR}/packages.x86_64"
        continue
    fi

    echo "==> Cloning ${pkg} from AUR..."
    rm -rf "${BUILD_DIR:?}/${pkg}"
    git clone "https://aur.archlinux.org/${pkg}.git" "${BUILD_DIR}/${pkg}"

    echo "==> Building ${pkg}..."
    pushd "${BUILD_DIR}/${pkg}" >/dev/null
    BUILDDIR="${BUILD_DIR}/makepkg-build" makepkg -s --noconfirm
    cp -v ./*.pkg.tar.zst "${REPO_DIR}/"
    popd >/dev/null

    rm -rf "${BUILD_DIR:?}/${pkg}" "${BUILD_DIR}/makepkg-build"
    sed -i "s/^# ${pkg}$/${pkg}/" "${SCRIPT_DIR}/packages.x86_64"
done

echo "==> Updating local custom repository..."
repo-add "${REPO_DIR}/custom.db.tar.gz" "${REPO_DIR}"/*.pkg.tar.zst

echo "==> Done! All AUR packages added to ${REPO_DIR} and enabled in packages.x86_64."
