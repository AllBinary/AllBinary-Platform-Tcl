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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InputProcessor}

if {[info object isa class ::FormInputProcessor]} {
    oo::define ::FormInputProcessor superclass ::InputProcessor
} else {
oo::class create ::FormInputProcessor {
    superclass ::InputProcessor
}
}

oo::define ::FormInputProcessor {
    method initDefaults_FormInputProcessor {} {
        my variable logUtil commonStrings gameKeyEventFactory downKeyEventHandler upGameKeyEventHandler inputFactory platformKeyFactory allBinaryGameCanvas
        set logUtil {}
        set commonStrings {}
        set gameKeyEventFactory {}
        set downKeyEventHandler {}
        set upGameKeyEventHandler {}
        set inputFactory {}
        set platformKeyFactory {}
        set allBinaryGameCanvas {}
    }
    method initFields_FormInputProcessor {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset gameKeyEventFactory [::GameKeyEventFactory::getInstance]
        my jset downKeyEventHandler [::DownKeyEventHandler::getInstance]
        my jset upGameKeyEventHandler [::UpGameKeyEventHandler::getInstance]
        my jset inputFactory [::InputFactory::getInstance]
        my jset platformKeyFactory [::PlatformKeyFactory::getInstance]
        
        return
    }
    
    constructor {allBinaryGameCanvas} {
        my initDefaults_FormInputProcessor
        next
        my initFields_FormInputProcessor
        my jset allBinaryGameCanvas $allBinaryGameCanvas
    }
    

    method keyPressedByDevice {keyCode deviceId} {
        my variable inputFactory
        try {
            ::PreLogUtil::put [jstr [[[[[[::StringMaker new] append [$inputFactory jget KEY_CODE_LABEL]] appendint $keyCode] append [[::CommonSeps::getInstance] jget SPACE]] append [$inputFactory jget DEVICE_ID_LABEL]] appendint $deviceId]] [self] [[my jget gameInputStrings] jget KEY_PRESSED]
            set input [$inputFactory getInstanceById $keyCode]
            set gameKeyEvent [[my jget gameKeyEventFactory] getInstanceForInput [my jget allBinaryGameCanvas] $input]
            [my jget downKeyEventHandler] fireEventForGameKeyEvent $gameKeyEvent
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget gameInputStrings] jget ADD_KEY_EVENT] $e
        }
    }
    
    method keyReleasedByDevice {args} {
        if {[llength $args] == 3} {
            lassign $args canvas keyCode deviceId
        my variable upGameKeyEventHandler inputFactory
        try {
            set input [$inputFactory getInstanceById $keyCode]
            if {[[my jget platformKeyFactory] isEnter $input]} {
                ::PreLogUtil::put [jstr [[[[[[::StringMaker new] append [$inputFactory jget KEY_CODE_LABEL]] appendint $keyCode] append [[::CommonSeps::getInstance] jget SPACE]] append [$inputFactory jget DEVICE_ID_LABEL]] appendint $deviceId]] [self] [[my jget gameInputStrings] jget KEY_RELEASED]
                set gameKey [[::GameKeyFactory::getInstance] jget KEY_NUM0]
                set gameKeyEventSourceInterface $canvas
                set gameKeyEvent [[my jget gameKeyEventFactory] getInstanceForInput $gameKeyEventSourceInterface $gameKey]
                $upGameKeyEventHandler fireEvent $gameKeyEvent
                [$upGameKeyEventHandler getInstanceForDevice $deviceId] fireEvent $gameKeyEvent
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget gameInputStrings] jget ADD_KEY_EVENT] $e
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.FormInputProcessor} ::FormInputProcessor

namespace eval ::FormInputProcessor {
}


