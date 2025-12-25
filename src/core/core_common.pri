# NOTE: The TARGET, QT, QT_PRIVATE variables are used in both core_module.pro and core_gyp_generator.pro
# gyp/ninja will take care of the compilation, qmake/make will finish with linking and install.

# Force-disable V8 snapshots for ARM cross-compilation
contains(QT_ARCH, arm) {
    message("ARM Cross-compilation detected: Disabling V8 Snapshot to avoid mksnapshot crash.")
    CONFIG += no-webengine-v8-snapshot
    QT_CONFIG -= webengine-v8-snapshot
}

TARGET = QtWebEngineCore
QT += qml quick webchannel
QT_PRIVATE += quick-private gui-private core-private webenginecoreheaders-private

qtHaveModule(positioning):QT += positioning
