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

if {[info object isa class ::GameCanvasPauseRunnable]} {
    oo::define ::GameCanvasPauseRunnable superclass ::GameRunnable
} else {
oo::class create ::GameCanvasPauseRunnable {
    superclass ::GameRunnable
}
}

oo::define ::GameCanvasPauseRunnable {
    method initDefaults_GameCanvasPauseRunnable {} {
        my variable logUtil allBinaryGameCanvas
        set logUtil {}
        set allBinaryGameCanvas {}
    }
    method initFields_GameCanvasPauseRunnable {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {allBinaryGameCanvas} {
        my initDefaults_GameCanvasPauseRunnable
        next
        my initFields_GameCanvasPauseRunnable
        my jset allBinaryGameCanvas $allBinaryGameCanvas
    }
    
    method run {args} {
        if {[llength $args] == 0} {
            return
        }
        return [next {*}$args]
    }
    

    method processLoopSleep {} {
        try {
            set features [::Features::getInstance]
            set isOpenGL [$features isDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL]]
            if {$isOpenGL} {
                [my jget allBinaryGameCanvas] processSleep
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.GameCanvasPauseRunnable} ::GameCanvasPauseRunnable

namespace eval ::GameCanvasPauseRunnable {
}


