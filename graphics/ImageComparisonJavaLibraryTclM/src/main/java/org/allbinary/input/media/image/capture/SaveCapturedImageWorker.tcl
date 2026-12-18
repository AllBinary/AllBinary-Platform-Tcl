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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::SaveCapturedImageWorker]} {
    oo::define ::SaveCapturedImageWorker superclass ::BasicEventHandler
} else {
oo::class create ::SaveCapturedImageWorker {
    superclass ::BasicEventHandler
}
}

oo::define ::SaveCapturedImageWorker {
    method initDefaults_SaveCapturedImageWorker {} {
        my variable logUtil commonStrings running capturedImageWorkerResultsEventVector
        set logUtil {}
        set commonStrings {}
        set running false
        set capturedImageWorkerResultsEventVector {}
    }
    method initFields_SaveCapturedImageWorker {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        my jset capturedImageWorkerResultsEventVector [::BasicArrayListD new]
        return
    }
    
    constructor {} {
        my initDefaults_SaveCapturedImageWorker
        next
        my initFields_SaveCapturedImageWorker
    }
    

    method isRunning {} {
        return [my jget running]
    }
    

    method setRunning {running} {
        my jset running $running
    }
    

    method onCaptureEvent {capturedImageEvent} {
        [my jget capturedImageWorkerResultsEventVector] add $capturedImageEvent
        my run
    }
    

    method onEvent {allBinaryEventObject} {
        my onCaptureEvent $allBinaryEventObject
    }
    

    method run {} {
        my variable logUtil commonStrings capturedImageWorkerResultsEventVector
        try {
            $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget RUN]
            my setRunning true
            set timeHelper [::TimeDelayHelper new 1000]
            $timeHelper setStartTimeTNT
            set capturedImageWorkerResultsEvent [$capturedImageWorkerResultsEventVector get 0]
            set screenBufferedImage [$capturedImageWorkerResultsEvent getBufferedImage]
            [::CapturedImageInputOutput new] save $screenBufferedImage [$capturedImageWorkerResultsEvent getFrame]
            $capturedImageWorkerResultsEventVector remove $capturedImageWorkerResultsEvent
            $logUtil putF [string cat [[::CommonLabels::getInstance] jget ELAPSED] [jstr [$timeHelper getElapsedTNT]]] [self] [$commonStrings jget RUN]
            my setRunning false
            $logUtil putF [$commonStrings jget END] [self] [$commonStrings jget RUN]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.input.media.image.capture.SaveCapturedImageWorker} ::SaveCapturedImageWorker {::CapturedImageWorkerResultsListener}

namespace eval ::SaveCapturedImageWorker {
}


