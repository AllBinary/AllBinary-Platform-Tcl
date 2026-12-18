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

if {[info object isa class ::SaveHighScoreRunnable]} {
    oo::define ::SaveHighScoreRunnable superclass ::JObject
} else {
oo::class create ::SaveHighScoreRunnable {
    superclass ::JObject
}
}

oo::define ::SaveHighScoreRunnable {
    method initDefaults_SaveHighScoreRunnable {} {
        my variable progressCanvas isLast textBox
        set progressCanvas {}
        set isLast false
        set textBox {}
    }
    method initFields_SaveHighScoreRunnable {} {
        my jset progressCanvas [::ProgressCanvasFactory::getInstance]
        
        
        return
    }
    
    constructor {isLast textBox} {
        my initDefaults_SaveHighScoreRunnable
        next
        my initFields_SaveHighScoreRunnable
        my jset isLast $isLast
        my jset textBox $textBox
    }
    

    method run {} {
        my variable textBox
        set logUtil [::LogUtil::getInstance]
        try {
            if {[my jget isLast]} {
                $textBox submit
            } else {
                $textBox saveHighScore
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "run" $e
            [my jget progressCanvas] end
        }
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.SaveHighScoreRunnable} ::SaveHighScoreRunnable {::Runnable}

namespace eval ::SaveHighScoreRunnable {
}


