QT       += core gui
QT       += serialport
QT       += multimedia

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

CONFIG += c++11

# You can make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0

SOURCES += \
    debuglogger.cpp \
    dialogcommand.cpp \
    dialogconfig.cpp \
    dialogcwkeyer.cpp \
    dialognetrigctl.cpp \
    dialogradioinfo.cpp \
    dialogsetup.cpp \
    dialogvoicekeyer.cpp \
    guidata.cpp \
    main.cpp \
    mainwindow.cpp \
    netrigctl.cpp \
    rigcommand.cpp \
    rigdaemon.cpp \
    rigdata.cpp \
    smeter.cpp \
    submeter.cpp \
    vfodisplay.cpp \
    winkeyer.cpp

HEADERS += \
    apppaths.h \
    debuglogger.h \
    dialogcommand.h \
    dialogconfig.h \
    dialogcwkeyer.h \
    dialognetrigctl.h \
    dialogradioinfo.h \
    dialogsetup.h \
    dialogvoicekeyer.h \
    guidata.h \
    mainwindow.h \
    netrigctl.h \
    rigcommand.h \
    rigdaemon.h \
    rigdata.h \
    smeter.h \
    submeter.h \
    vfodisplay.h \
    winkeyer.h

FORMS += \
    dialogcommand.ui \
    dialogconfig.ui \
    dialogcwkeyer.ui \
    dialognetrigctl.ui \
    dialogradioinfo.ui \
    dialogsetup.ui \
    dialogvoicekeyer.ui \
    mainwindow.ui

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target

VERSION = 1.5.1

# Windows
win32 {
    RC_ICONS = catradio.ico
    QMAKE_TARGET_COPYRIGHT = IZ8EWD

    equals(QT_ARCH, i386) {      #Win32
        message("Build Win32")
        DESTDIR = $$PWD/release/win32/CatRadio/
        isEmpty(HAMLIB_PREFIX) {
            LIBS += -L$$PWD/hamlib_w32/ -lhamlib
            INCLUDEPATH += $$PWD/hamlib_w32
        } else {
            LIBS += -L$$HAMLIB_PREFIX/lib/gcc -lhamlib
            INCLUDEPATH += $$HAMLIB_PREFIX/include $$HAMLIB_PREFIX/include/hamlib
        }
    }

    equals(QT_ARCH, x86_64) {   #Win64
        message("Build Win64")
        DESTDIR = $$PWD/release/win64/CatRadio/
        isEmpty(HAMLIB_PREFIX) {
            LIBS += -L$$PWD/hamlib/ -lhamlib
            INCLUDEPATH += $$PWD/hamlib
        } else {
            LIBS += -L$$HAMLIB_PREFIX/lib/gcc -lhamlib
            INCLUDEPATH += $$HAMLIB_PREFIX/include $$HAMLIB_PREFIX/include/hamlib
        }
    }
}

# Linux
unix:!macx {
    message("Build Linux")
    isEmpty(HAMLIB_PREFIX) {
        LIBS += -L$$PWD/hamlib/ -lhamlib
        INCLUDEPATH += $$PWD/hamlib
    } else {
        LIBS += -L$$HAMLIB_PREFIX/lib -lhamlib
        INCLUDEPATH += $$HAMLIB_PREFIX/include $$HAMLIB_PREFIX/include/hamlib
    }
    QMAKE_LFLAGS += -Wl,-rpath,\\$\$ORIGIN/hamlib/ #Set runtime shared libraries path to use local hamlib library
}

RESOURCES += qdarkstyle/dark/darkstyle.qrc \  #Include darkstyle
    icons.qrc #include icons

QMAKE_LFLAGS += -no-pie #No Position Independent Executable
