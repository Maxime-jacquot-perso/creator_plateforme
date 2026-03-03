#!/bin/bash
# Script pour nettoyer les resource forks et métadonnées macOS avant la signature

# Ne pas utiliser set -e car certaines commandes peuvent échouer sans problème

# Nettoyer les métadonnées de tous les frameworks dans le dossier de build
if [ -d "${TARGET_BUILD_DIR}" ]; then
    echo "🧹 Nettoyage des métadonnées macOS de tous les frameworks..."
    
    # Nettoyer tous les fichiers binaires dans les frameworks (c'est ce que codesign signe)
    find "${TARGET_BUILD_DIR}" -type f -path "*.framework/*" ! -name "*.h" ! -name "*.swift" ! -name "*.m" ! -name "*.mm" ! -name "*.plist" ! -name "*.strings" ! -name "*.json" ! -name "*.png" ! -name "*.jpg" ! -name "*.jpeg" -exec xattr -c {} \; 2>/dev/null || true
    
    # Nettoyer tous les frameworks (.framework)
    find "${TARGET_BUILD_DIR}" -name "*.framework" -type d -exec xattr -rc {} \; 2>/dev/null || true
    find "${TARGET_BUILD_DIR}" -name "*.framework" -type d -exec find {} -name "._*" -delete \; 2>/dev/null || true
    
    # Nettoyer spécifiquement les binaires principaux
    if [ -f "${TARGET_BUILD_DIR}/Flutter.framework/Flutter" ]; then
        echo "🧹 Nettoyage de Flutter.framework/Flutter..."
        xattr -c "${TARGET_BUILD_DIR}/Flutter.framework/Flutter" 2>/dev/null || true
    fi
    
    if [ -f "${TARGET_BUILD_DIR}/App.framework/App" ]; then
        echo "🧹 Nettoyage de App.framework/App..."
        xattr -c "${TARGET_BUILD_DIR}/App.framework/App" 2>/dev/null || true
    fi
    
    # Nettoyer spécifiquement Flutter.framework
    if [ -d "${TARGET_BUILD_DIR}/Flutter.framework" ]; then
        echo "🧹 Nettoyage spécifique de Flutter.framework..."
        xattr -rc "${TARGET_BUILD_DIR}/Flutter.framework" 2>/dev/null || true
        find "${TARGET_BUILD_DIR}/Flutter.framework" -name "._*" -delete 2>/dev/null || true
    fi
    
    # Nettoyer spécifiquement App.framework
    if [ -d "${TARGET_BUILD_DIR}/App.framework" ]; then
        echo "🧹 Nettoyage spécifique de App.framework..."
        xattr -rc "${TARGET_BUILD_DIR}/App.framework" 2>/dev/null || true
        find "${TARGET_BUILD_DIR}/App.framework" -name "._*" -delete 2>/dev/null || true
        # Nettoyer à nouveau le binaire après nettoyage du dossier
        if [ -f "${TARGET_BUILD_DIR}/App.framework/App" ]; then
            xattr -c "${TARGET_BUILD_DIR}/App.framework/App" 2>/dev/null || true
        fi
    fi
fi

# Nettoyer les métadonnées de l'app
if [ -d "${TARGET_BUILD_DIR}/${PRODUCT_NAME}.app" ]; then
    echo "🧹 Nettoyage des métadonnées de ${PRODUCT_NAME}.app..."
    xattr -rc "${TARGET_BUILD_DIR}/${PRODUCT_NAME}.app" 2>/dev/null || true
    find "${TARGET_BUILD_DIR}/${PRODUCT_NAME}.app" -name "._*" -delete 2>/dev/null || true
fi

echo "✅ Nettoyage terminé"

