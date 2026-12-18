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

if {[info object isa class ::GameCanvasRunnable]} {
    oo::define ::GameCanvasRunnable superclass ::GameRunnable
} else {
oo::class create ::GameCanvasRunnable {
    superclass ::GameRunnable
}
}

oo::define ::GameCanvasRunnable {
    method initDefaults_GameCanvasRunnable {} {
        my variable logUtil gameTickDisplayInfoSingleton allBinaryGameCanvas gameTickTimeDelayHelper
        set logUtil {}
        set gameTickDisplayInfoSingleton {}
        set allBinaryGameCanvas {}
        set gameTickTimeDelayHelper {}
    }
    method initFields_GameCanvasRunnable {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset gameTickDisplayInfoSingleton [::GameTickDisplayInfoSingleton::getInstance]
        
        my jset gameTickTimeDelayHelper [::GameTickTimeDelayHelperFactory::getInstance]
        return
    }
    
    constructor {allBinaryGameCanvas} {
        my initDefaults_GameCanvasRunnable
        next
        my initFields_GameCanvasRunnable
        my jset allBinaryGameCanvas $allBinaryGameCanvas
    }
    
    method run {args} {
        if {[llength $args] == 0} {
        my variable allBinaryGameCanvas
        try {
            [$allBinaryGameCanvas getLoopTimeHelperP] setStartTime [[my jget gameTickTimeDelayHelper] setStartTime]
            [my jget gameTickDisplayInfoSingleton] update
            $allBinaryGameCanvas processGame
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
            return
        }
        return [next {*}$args]
    }
    

    method processLoopSleep {} {
        [my jget allBinaryGameCanvas] processLoopSleep
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.GameCanvasRunnable} ::GameCanvasRunnable

namespace eval ::GameCanvasRunnable {
}


