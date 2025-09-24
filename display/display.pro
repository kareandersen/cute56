QT	+= core gui widgets

TARGET	= cute56
TEMPLATE = app

SOURCES += main.cpp \
	mainwindow.cpp \
	glwidget.cpp \
	moduledialog.cpp \
	dspwrapper.cpp \
	atarithread.cpp \
	debugger.cpp

HEADERS  += mainwindow.h \
	glwidget.h \
	moduledialog.h \
	dspwrapper.h \
	atarithread.h \
	debugger.h

FORMS    += mainwindow.ui \
	moduledialog.ui \
	debugger.ui

win32:CONFIG(release, debug|release): LIBS += -L$$OUT_PWD/../dsplib/release/ -ldsp -lOpenGL32
else:win32:CONFIG(debug, debug|release): LIBS += -L$$OUT_PWD/../dsplib/debug/ -ldsp -lOpenGL32
else:unix: LIBS += -L$$OUT_PWD/../dsplib/ -ldsp

INCLUDEPATH += $$PWD/../dsplib
DEPENDPATH += $$PWD/../dsplib

# just to see the header file
INCLUDEPATH += $$PWD/../atari
# and to enable host features
DEFINES	+= HOST

# macOS-specific app bundle library installation
macx {
    # Copy DSP library into app bundle
    dsplib.path = Contents/Frameworks
    dsplib.files = $$OUT_PWD/../dsplib/libdsp.1.0.0.dylib

    QMAKE_BUNDLE_DATA += dsplib

    # Fix library path in executable post-build
    QMAKE_POST_LINK += install_name_tool -change libdsp.1.dylib @executable_path/../Frameworks/libdsp.1.0.0.dylib $(TARGET)

}
