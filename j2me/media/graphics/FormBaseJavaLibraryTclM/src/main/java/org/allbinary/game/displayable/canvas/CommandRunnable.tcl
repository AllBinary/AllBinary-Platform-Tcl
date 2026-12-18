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

if {[info object isa class ::CommandRunnable]} {
    oo::define ::CommandRunnable superclass ::JObject
} else {
oo::class create ::CommandRunnable {
    superclass ::JObject
}
}

oo::define ::CommandRunnable {
    method initDefaults_CommandRunnable {} {
        my variable logUtil commonStrings commandFormInputProcessor command
        set logUtil {}
        set commonStrings {}
        set commandFormInputProcessor {}
        set command {}
    }
    method initFields_CommandRunnable {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {commandFormInputProcessor command} {
        my initDefaults_CommandRunnable
        next
        my initFields_CommandRunnable
        my jset commandFormInputProcessor $commandFormInputProcessor
        my jset command $command
    }
    

    method run {} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START_RUNNABLE] [self] [$commonStrings jget RUN]
            set canvas [[my jget commandFormInputProcessor] getCanvas]
            set commandListener [$canvas getCustomCommandListener]
            $commandListener commandAction [my jget command] $canvas
            $logUtil putF [$commonStrings jget END_RUNNABLE] [self] [$commonStrings jget RUN]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.CommandRunnable} ::CommandRunnable {::Runnable}

namespace eval ::CommandRunnable {
}


