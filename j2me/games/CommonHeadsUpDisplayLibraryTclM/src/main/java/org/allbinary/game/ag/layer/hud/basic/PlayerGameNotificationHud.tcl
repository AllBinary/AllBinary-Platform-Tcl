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
# package org.allbinary.game.ag.layer.hud.basic
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameNotificationHud}

if {[info object isa class ::PlayerGameNotificationHud]} {
    oo::define ::PlayerGameNotificationHud superclass ::GameNotificationHud
} else {
oo::class create ::PlayerGameNotificationHud {
    superclass ::GameNotificationHud
}
}

oo::define ::PlayerGameNotificationHud {
    method initDefaults_PlayerGameNotificationHud {} {
        my variable gameTickTimeDelayHelper EMPTY_STRING displayInfo timeDelayHelper circularIndexUtil gameNotification permanentGameNotification setAndRemoveProcessor nextUnremoveableProcessor processor PERMANENT_GAME_NOTIFICATION lastString string point width
        set gameTickTimeDelayHelper {}
        set EMPTY_STRING {}
        set displayInfo {}
        set timeDelayHelper {}
        set circularIndexUtil {}
        set gameNotification {}
        set permanentGameNotification {}
        set setAndRemoveProcessor {}
        set nextUnremoveableProcessor {}
        set processor {}
        set PERMANENT_GAME_NOTIFICATION {}
        set lastString {}
        set string {}
        set point {}
        set width 0
    }
    method initFields_PlayerGameNotificationHud {} {
        my jset gameTickTimeDelayHelper [::GameTickTimeDelayHelperFactory::getInstance]
        my jset EMPTY_STRING [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset displayInfo [::DisplayInfoSingleton::getInstance]
        my jset timeDelayHelper [::TimeDelayHelper new 0]
        
        my jset gameNotification [::GameNotification new]
        my jset permanentGameNotification [::GameNotification new]
        my jset setAndRemoveProcessor [::SetAndRemoveProcessor new [self]]
        my jset nextUnremoveableProcessor [::NextUnremoveableProcessor new [self]]
        my jset processor [::Processor::getInstance]
        my jset PERMANENT_GAME_NOTIFICATION "Permanent Game Notification: "
        my jset lastString [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset string [my jget EMPTY_STRING]
        my jset point [::CustomGPoint::staticGet_NULL_CUSTOM_POINT]
        
        return
    }
    
    constructor {location direction bufferZone basicColor} {
        my initDefaults_PlayerGameNotificationHud
        next $location $direction $bufferZone $basicColor
        my initFields_PlayerGameNotificationHud
        my jset circularIndexUtil [::CircularIndexUtil::createInstance 0]
        set gameNotificationEventHandler [::GameNotificationEventHandler::getInstance]
        $gameNotificationEventHandler removeAllListeners
        $gameNotificationEventHandler addListenerInterface [self]
    }
    

    method updateMeasurement {graphics} {
        my variable processor
        try {
            my [jsupermethod [self class] updateMeasurement] $graphics
            set font [$graphics getFont]
            my jset width [$font stringWidth [my jget string]]
            $processor process
            my jset processor [::Processor::getInstance]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set logUtil [::LogUtil::getInstance]
            set commonStrings [::CommonStrings::getInstance]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget UPDATE] $e
        }
    }
    
    method getPoint {args} {
        if {[llength $args] == 2} {
            lassign $args x y
        my variable point
        my jset point [::CustomGPoint::getInstance3 0 0]
        $point setX $x
        $point setY $y
        return $point
            return
        }
        return [next {*}$args]
    }
    
    method add {args} {
        if {[llength $args] == 4} {
            lassign $args string seconds basicColor permanent
        my variable permanentGameNotification lastString
        if {[junbox $permanent booleanValue]} {
            if {[expr {$lastString ne $string}]} {
                my jset lastString $string
                [my jget logUtil] putF [jstr [[[::StringMaker new] append [my jget PERMANENT_GAME_NOTIFICATION]] append $string]] [self] [[my jget commonStrings] jget ADD]
            }
            $permanentGameNotification add $string $seconds $basicColor
            [my jget circularIndexUtil] setSize [$permanentGameNotification getSize]
        } else {
            [my jget gameNotification] add $string $seconds $basicColor
        }
            return
        }
        return [next {*}$args]
    }
    

    method processTick {} {
        if {[[my jget timeDelayHelper] isTime [[my jget gameTickTimeDelayHelper] jget startTime]]} {
            set gameAdState [[::GameAdStateFactory::getInstance] getCurrentInstance]
            if {[$gameAdState isShowingAtLocation [my getLocation]]} {
                my jset offsetY [expr {-54}]
            } else {
                my jset offsetY 0
            }
            if {[expr {[[my jget gameNotification] getSize] > 0}]} {
                my setAndRemove
            } elseif {[expr {[[my jget permanentGameNotification] getSize] > 0}]} {
                my setNextUnremoveable
            } else {
                my jset string [my jget EMPTY_STRING]
            }
        }
    }
    

    method setAndRemove {} {
        my jset string [[[my jget gameNotification] jget stringList] removeAt 0]
        my jset processor [my jget setAndRemoveProcessor]
    }
    

    method setAndRemoveProcess {} {
        my variable gameNotification point
        my setX [expr {[jint [expr {[[my jget displayInfo] getLastWidth] - [my jget width]}]] >> 1}]
        $point setX [my getX]
        $point setY [my getY]
        set time [[$gameNotification jget timeList] removeAt 0]
        set iTime [jint [expr {[junbox $time intValue] * 1000}]]
        if {[expr {$iTime == 0}]} {
            set iTime 500
        }
        [my jget timeDelayHelper] jset delay $iTime
        my setBasicColorP [[$gameNotification jget colorList] removeAt 0]
    }
    

    method setNextUnremoveable {} {
        set index [[my jget circularIndexUtil] getIndex]
        my jset string [[[[my jget permanentGameNotification] jget stringList] jget objectArray] get $index]
        my jset processor [my jget nextUnremoveableProcessor]
    }
    

    method setNextUnremoveableProcess {} {
        my variable circularIndexUtil permanentGameNotification point
        set index [$circularIndexUtil getIndex]
        my setX [expr {[jint [expr {[[my jget displayInfo] getLastWidth] - [my jget width]}]] >> 1}]
        $point setX [my getX]
        $point setY [my getY]
        set time [[[$permanentGameNotification jget timeList] jget objectArray] get $index]
        [my jget timeDelayHelper] jset delay [jint [expr {[junbox $time intValue] * 1000}]]
        my setBasicColorP [[[$permanentGameNotification jget colorList] jget objectArray] get $index]
        $circularIndexUtil next
    }
    

    method clear {} {
        [my jget gameNotification] clear
        [my jget permanentGameNotification] clear
    }
    

    method paint {graphics} {
        [my jget myFontProcessor] process $graphics
        my [jsupermethod [self class] paintString] $graphics [my jget string]
    }
}
jregisterclass {org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud} ::PlayerGameNotificationHud {::UpdateMyFontInterface}

namespace eval ::PlayerGameNotificationHud {
}


