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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameRunnable}

if {[info object isa class ::GameFrameRunnable]} {
    oo::define ::GameFrameRunnable superclass ::GameRunnable
} else {
oo::class create ::GameFrameRunnable {
    superclass ::GameRunnable
}
}

oo::define ::GameFrameRunnable {
    method initDefaults_GameFrameRunnable {} {
        my variable logUtil gameTickDisplayInfoSingleton allBinaryGameCanvas gameTickTimeDelayHelper
        set logUtil {}
        set gameTickDisplayInfoSingleton {}
        set allBinaryGameCanvas {}
        set gameTickTimeDelayHelper {}
    }
    method initFields_GameFrameRunnable {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset gameTickDisplayInfoSingleton [::GameTickDisplayInfoSingleton::getInstance]
        
        my jset gameTickTimeDelayHelper [::GameTickTimeDelayHelperFactory::getInstance]
        return
    }
    
    constructor {allBinaryGameCanvas} {
        my initDefaults_GameFrameRunnable
        next
        my initFields_GameFrameRunnable
        my jset allBinaryGameCanvas $allBinaryGameCanvas
    }
    
    method run {args} {
        if {[llength $args] == 0} {
        try {
            set allBinaryGameCanvas [my jget allBinaryGameCanvas]
            [$allBinaryGameCanvas getLoopTimeHelperP] setStartTime [[my jget gameTickTimeDelayHelper] setStartTime]
            [my jget gameTickDisplayInfoSingleton] update
            $allBinaryGameCanvas processGame
            if {[expr {[expr {![$allBinaryGameCanvas isRunning]}] || [$allBinaryGameCanvas isPaused]}]} {
                $allBinaryGameCanvas notifyDonePainting
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.GameFrameRunnable} ::GameFrameRunnable

namespace eval ::GameFrameRunnable {
}


