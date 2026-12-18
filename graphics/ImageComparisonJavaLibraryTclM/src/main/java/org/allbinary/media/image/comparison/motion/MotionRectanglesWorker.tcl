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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::MotionRectanglesWorker]} {
    oo::define ::MotionRectanglesWorker superclass ::BasicEventHandler
} else {
oo::class create ::MotionRectanglesWorker {
    superclass ::BasicEventHandler
}
}

oo::define ::MotionRectanglesWorker {
    method initDefaults_MotionRectanglesWorker {} {
        my variable logUtil commonStrings imageComparisonInfoVector motionRectangleConstraintsInterface index running
        set logUtil {}
        set commonStrings {}
        set imageComparisonInfoVector {}
        set motionRectangleConstraintsInterface {}
        set index 0
        set running false
    }
    method initFields_MotionRectanglesWorker {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset imageComparisonInfoVector [::BasicArrayListD new]
        
        
        
        return
    }
    
    constructor {motionRectangleConstraintsInterface} {
        my initDefaults_MotionRectanglesWorker
        next
        my initFields_MotionRectanglesWorker
        my jset motionRectangleConstraintsInterface $motionRectangleConstraintsInterface
    }
    

    method onImageComparisonResultsEvent {imageComparisonResultsEvent} {
        [my jget imageComparisonInfoVector] add $imageComparisonResultsEvent
        my run
    }
    

    method onEvent {allBinaryEventObject} {
        my onImageComparisonResultsEvent $allBinaryEventObject
    }
    

    method isRunning {} {
        return [my jget running]
    }
    

    method setRunning {running} {
        my jset running $running
    }
    

    method run {} {
        my variable logUtil commonStrings imageComparisonInfoVector
        try {
            $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget RUN]
            my setRunning true
            set timeHelper [::TimeDelayHelper new 1000]
            $timeHelper setStartTimeTNT
            set imageComparisonResultsEvent [$imageComparisonInfoVector get 0]
            set imageComparisonInfo [$imageComparisonResultsEvent getImageComparisonResult]
            $logUtil putF [jstr $imageComparisonInfo] [self] [$commonStrings jget RUN]
            set allMotionRectangles [::AllMotionRectangles new $imageComparisonInfo]
            [::AllMotionRectanglesResultsCacheSingleton::getInstance] add [::MotionRectanglesResultsFrameCacheable new $allMotionRectangles [$imageComparisonInfo getFrameTwo]]
            set consolidatedMotionRectangles [::ConsolidateMotionRectangles new $allMotionRectangles]
            [::ConsolidatedMotionRectanglesResultsCacheSingleton::getInstance] add [::MotionRectanglesResultsFrameCacheable new $consolidatedMotionRectangles [$imageComparisonInfo getFrameTwo]]
            set constrainedMotionRectangles [::ConstrainedMotionRectangles new [my jget motionRectangleConstraintsInterface] $consolidatedMotionRectangles]
            $constrainedMotionRectangles applyMotionRectangleConstraints $consolidatedMotionRectangles
            [::ConstrainedMotionRectanglesResultsCacheSingleton::getInstance] add [::MotionRectanglesResultsFrameCacheable new $constrainedMotionRectangles [$imageComparisonInfo getFrameTwo]]
            my fireEvent [::MotionRectanglesResultsEvent new [self] [$imageComparisonInfo getFrameTwo] $constrainedMotionRectangles]
            $imageComparisonInfoVector remove $imageComparisonResultsEvent
            my jpostinc index 1
            $logUtil putF [string cat [[::CommonLabels::getInstance] jget ELAPSED] [jstr [$timeHelper getElapsedTNT]]] [self] [$commonStrings jget RUN]
            my setRunning false
            $logUtil putF [$commonStrings jget END] [self] [$commonStrings jget RUN]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.media.image.comparison.motion.MotionRectanglesWorker} ::MotionRectanglesWorker {::ImageComparisonResultsListener}

namespace eval ::MotionRectanglesWorker {
}


