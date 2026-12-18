#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture

if {[info object isa class ::ScreenScavangerRobot]} {
    oo::define ::ScreenScavangerRobot superclass ::JObject
} else {
oo::class create ::ScreenScavangerRobot {
    superclass ::JObject
}
}

oo::define ::ScreenScavangerRobot {
    method initDefaults_ScreenScavangerRobot {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_ScreenScavangerRobot {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_ScreenScavangerRobot
        next
        my initFields_ScreenScavangerRobot
    }
    

    method getScreenAsBufferedImages {} {
        my variable logUtil
        $logUtil putF [[my jget commonStrings] jget START] [self] "getScreenAsBufferedImages"
        set dimScreenSize [[::Toolkit::getDefaultToolkit] getScreenSize]
        set rectScreenSize [::Rectangle new $dimScreenSize]
        set robotHashtable [[::InputRobotFactory::getInstance] get]
        set bufferedImageArray [jarray 1 {} {ClassOrInterfaceType}]
        set index 0
        set inputRobotInterface [$robotHashtable get "Java Robot"]
        $bufferedImageArray set $index [$inputRobotInterface createScreenCapture $rectScreenSize]
        $logUtil putF "Finish" [self] "getScreenAsBufferedImages"
        return $bufferedImageArray
    }
}
jregisterclass {org.allbinary.input.media.image.capture.ScreenScavangerRobot} ::ScreenScavangerRobot

namespace eval ::ScreenScavangerRobot {
}


