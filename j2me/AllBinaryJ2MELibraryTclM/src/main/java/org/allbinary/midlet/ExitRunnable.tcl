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
# package org.allbinary.midlet

if {[info object isa class ::ExitRunnable]} {
    oo::define ::ExitRunnable superclass ::JObject
} else {
oo::class create ::ExitRunnable {
    superclass ::JObject
}
}

oo::define ::ExitRunnable {
    method initDefaults_ExitRunnable {} {
        my variable logUtil commonStrings midlet processor isProgress
        set logUtil {}
        set commonStrings {}
        set midlet {}
        set processor {}
        set isProgress false
    }
    method initFields_ExitRunnable {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        return
    }
    
    constructor {midlet processor isProgress} {
        my initDefaults_ExitRunnable
        next
        my initFields_ExitRunnable
        my jset midlet $midlet
        my jset isProgress $isProgress
        my jset processor $processor
    }
    

    method run {} {
        my variable logUtil commonStrings midlet processor
        try {
            $logUtil putF [$commonStrings jget START_RUNNABLE] [self] [$commonStrings jget RUN]
            $midlet destroyAppInRunnable false [my jget isProgress]
            $midlet setDisplay [::NullCanvas::staticGet_NULL_CANVAS]
            $midlet notifyDestroyed
            $logUtil putF [$commonStrings jget END_RUNNABLE] [self] [$commonStrings jget RUN]
            $processor process
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            try {
                $processor process
            } on error {e2 jcatchOptions} {
            set e2 [jcaughtThrowable $e2 $jcatchOptions]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            }
        }
    }
}
jregisterclass {org.allbinary.midlet.ExitRunnable} ::ExitRunnable {::Runnable}

namespace eval ::ExitRunnable {
}


