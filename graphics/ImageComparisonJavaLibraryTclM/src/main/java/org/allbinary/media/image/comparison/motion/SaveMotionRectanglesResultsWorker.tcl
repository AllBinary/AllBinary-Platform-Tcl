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
# package org.allbinary.media.image.comparison.motion

if {[info object isa class ::SaveMotionRectanglesResultsWorker]} {
    oo::define ::SaveMotionRectanglesResultsWorker superclass ::JObject
} else {
oo::class create ::SaveMotionRectanglesResultsWorker {
    superclass ::JObject
}
}

oo::define ::SaveMotionRectanglesResultsWorker {
    method initDefaults_SaveMotionRectanglesResultsWorker {} {
        my variable logUtil commonStrings running motionRectanglesVector
        set logUtil {}
        set commonStrings {}
        set running false
        set motionRectanglesVector {}
    }
    method initFields_SaveMotionRectanglesResultsWorker {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_SaveMotionRectanglesResultsWorker
        next
        my initFields_SaveMotionRectanglesResultsWorker
        my jset motionRectanglesVector [::BasicArrayListD new]
    }
    

    method getMotionRectanglesVector {} {
        return [my jget motionRectanglesVector]
    }
    

    method onMotionRectanglesImageComparisonResultsEvent {motionRectanglesResultsEvent} {
        [my getMotionRectanglesVector] add $motionRectanglesResultsEvent
        my run
    }
    

    method onEvent {allBinaryEventObject} {
        my onMotionRectanglesImageComparisonResultsEvent $allBinaryEventObject
    }
    

    method isRunning {} {
        return [my jget running]
    }
    

    method setRunning {running} {
        my jset running $running
    }
    

    method run {} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget RUN]
            my setRunning true
            set timeHelper [::TimeDelayHelper new 1000]
            $timeHelper setStartTimeTNT
            set motionRectanglesResultsEvent [[my getMotionRectanglesVector] get 0]
            set motionRectangles [$motionRectanglesResultsEvent getMotionRectangles]
            [::MotionRectanglesImageInputOutput new] save $motionRectangles [$motionRectanglesResultsEvent getFrame]
            [my getMotionRectanglesVector] remove $motionRectangles
            $logUtil putF [string cat [[::CommonLabels::getInstance] jget ELAPSED] [jstr [$timeHelper getElapsedTNT]]] [self] [$commonStrings jget RUN]
            $logUtil putF [$commonStrings jget END] [self] [$commonStrings jget RUN]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker} ::SaveMotionRectanglesResultsWorker {::MotionRectanglesResultsListener}

namespace eval ::SaveMotionRectanglesResultsWorker {
}


