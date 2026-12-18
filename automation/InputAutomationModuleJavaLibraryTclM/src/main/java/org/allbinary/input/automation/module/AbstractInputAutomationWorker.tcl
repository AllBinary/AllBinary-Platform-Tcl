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
# package org.allbinary.input.automation.module

if {[info object isa class ::AbstractInputAutomationWorker]} {
    oo::define ::AbstractInputAutomationWorker superclass ::JObject
} else {
oo::class create ::AbstractInputAutomationWorker {
    superclass ::JObject
}
}

oo::define ::AbstractInputAutomationWorker {
    method initDefaults_AbstractInputAutomationWorker {} {
        my variable logUtil commonStrings index running inputAutomationActionInterface captureWorkerInterface imageComparisonWorker motionRectanglesWorker captureThread
        set logUtil {}
        set commonStrings {}
        set index 0
        set running false
        set inputAutomationActionInterface {}
        set captureWorkerInterface {}
        set imageComparisonWorker {}
        set motionRectanglesWorker {}
        set captureThread {}
    }
    method initFields_AbstractInputAutomationWorker {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        return
    }
    
    constructor {inputAutomationActionInterface} {
        my initDefaults_AbstractInputAutomationWorker
        next
        my initFields_AbstractInputAutomationWorker
    }
    

    method setThread {thread} {
    }
    

    method isRunning {} {
        return [my jget running]
    }
    

    method setRunning {running} {
        my jset running $running
    }
    

    method isAnyDataWorkerRunning {} {
        my variable captureThread
        if {[expr {[expr {$captureThread ne {}}] && [expr {[expr {[expr {[$captureThread isAlive] || [[my getCaptureWorker] isRunning]}] || [[my getMotionRectanglesWorker] isRunning]}] || [[my getImageComparisonWorker] isRunning]}]}]} {
            return true
        }
        return false
    }
    

    method startDataWorkers {} {
        my variable captureThread
        if {[expr {![my isAnyDataWorkerRunning]}]} {
            my jset captureThread [::Thread new [my getCaptureWorker]]
            [my jget logUtil] putF [string cat "Starting CaptureWorkers - Need more images - Thread State: " [jstr [$captureThread getState]]] [self] "startCaptureWorkers"
            $captureThread start
        }
    }
    

    method waitForDataWorkers {} {
        while {[my isAnyDataWorkerRunning]} {
            [my jget logUtil] putF "Waiting" [self] [[my jget commonStrings] jget RUN]
            ::Thread::sleep 250
        }
    }
    

    method stopDataWorkers {} {
        [my getCaptureWorker] setRunning false
    }
    

    method process {} {
        ::error [jexception RuntimeException {}]
    }
    

    method run {} {
        my variable logUtil commonStrings index
        try {
            $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget RUN]
            my setRunning true
            set timeHelper [::TimeDelayHelper new 1000]
            while {[my isRunning]} {
                $timeHelper setStartTimeTNT
                my process
                my jpostinc index 1
                $logUtil putF [string cat [string cat [string cat [[::CommonLabels::getInstance] jget ELAPSED] [jstr [$timeHelper getElapsedTNT]]] " Index: "] [jstr $index]] [self] [$commonStrings jget RUN]
            }
            my stopDataWorkers
            my waitForDataWorkers
            $logUtil putF [$commonStrings jget END] [self] [$commonStrings jget RUN]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
    

    method getInputAutomationActionInterface {} {
        return [my jget inputAutomationActionInterface]
    }
    

    method setInputAutomationActionInterface {inputAutomationActionInterface} {
        my jset inputAutomationActionInterface $inputAutomationActionInterface
    }
    

    method getCaptureWorker {} {
        return [my jget captureWorkerInterface]
    }
    

    method setCaptureWorker {captureWorkerInterface} {
        my jset captureWorkerInterface $captureWorkerInterface
    }
    

    method getImageComparisonWorker {} {
        return [my jget imageComparisonWorker]
    }
    

    method setImageComparisonWorker {imageComparisonWorker} {
        my jset imageComparisonWorker $imageComparisonWorker
    }
    

    method getMotionRectanglesWorker {} {
        return [my jget motionRectanglesWorker]
    }
    

    method setMotionRectanglesWorker {motionRectanglesWorker} {
        my jset motionRectanglesWorker $motionRectanglesWorker
    }
}
jregisterclass {org.allbinary.input.automation.module.AbstractInputAutomationWorker} ::AbstractInputAutomationWorker {::RunnableInterface}

namespace eval ::AbstractInputAutomationWorker {
}


