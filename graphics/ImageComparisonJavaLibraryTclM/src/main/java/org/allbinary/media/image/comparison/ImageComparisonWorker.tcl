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
# package org.allbinary.media.image.comparison
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::ImageComparisonWorker]} {
    oo::define ::ImageComparisonWorker superclass ::BasicEventHandler
} else {
oo::class create ::ImageComparisonWorker {
    superclass ::BasicEventHandler
}
}

oo::define ::ImageComparisonWorker {
    method initDefaults_ImageComparisonWorker {} {
        my variable logUtil commonStrings bufferedImageVector imageComparatorConstraintsInterface imageComparator running index2
        set logUtil {}
        set commonStrings {}
        set bufferedImageVector {}
        set imageComparatorConstraintsInterface {}
        set imageComparator {}
        set running false
        set index2 0
    }
    method initFields_ImageComparisonWorker {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset bufferedImageVector [::BasicArrayListD new]
        
        
        
        
        return
    }
    
    constructor {imageComparatorConstraintsInterface} {
        my initDefaults_ImageComparisonWorker
        next
        my initFields_ImageComparisonWorker
        my jset imageComparatorConstraintsInterface $imageComparatorConstraintsInterface
        my jset imageComparator [::ImageComparator new $imageComparatorConstraintsInterface]
    }
    

    method isRunning {} {
        return [my jget running]
    }
    

    method setRunning {running} {
        my jset running $running
    }
    

    method onCaptureEvent {capturedImageWorkerResultsEvent} {
        my variable bufferedImageVector
        $bufferedImageVector add $capturedImageWorkerResultsEvent
        if {[expr {[$bufferedImageVector size] > 1}]} {
            my run
        }
    }
    

    method onEvent {allBinaryEventObject} {
        my onCaptureEvent $allBinaryEventObject
    }
    

    method run {} {
        my variable logUtil commonStrings bufferedImageVector imageComparatorConstraintsInterface index2
        try {
            $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget RUN]
            my setRunning true
            set timeHelper [::TimeDelayHelper new 1000]
            $timeHelper setStartTimeTNT
            if {[$imageComparatorConstraintsInterface isFrameAllowed $index2]} {
                set capturedImageWorkerResultsEvent [jarray 2 {} {ClassOrInterfaceType}]
                $capturedImageWorkerResultsEvent set 0 [$bufferedImageVector get 0]
                $capturedImageWorkerResultsEvent set 1 [$bufferedImageVector get 1]
                if {[expr {[$imageComparatorConstraintsInterface isImageValid [[$capturedImageWorkerResultsEvent get 0] getBufferedImage]] && [$imageComparatorConstraintsInterface isImageValid [[$capturedImageWorkerResultsEvent get 1] getBufferedImage]]}]} {
                    set imageComparisonResult [[my jget imageComparator] compare [[$capturedImageWorkerResultsEvent get 0] getBufferedImage] [[$capturedImageWorkerResultsEvent get 1] getBufferedImage] [[$capturedImageWorkerResultsEvent get 0] getFrame] [[$capturedImageWorkerResultsEvent get 1] getFrame] 0]
                    set frame [[$capturedImageWorkerResultsEvent get 1] getFrame]
                    set imageComparisonResultFrameCacheable [::ImageComparisonResultFrameCacheable new $imageComparisonResult $frame]
                    [::ImageComparisonResultCacheSingleton::getInstance] add $imageComparisonResultFrameCacheable
                    my fireEvent [::ImageComparisonResultsEvent new [self] $imageComparisonResult]
                    $logUtil putF [jstr [[[[[::StringMaker new] append "Image Comparison Result: "] append [jstr $imageComparisonResult]] append " for frame: "] appendlong $frame]] [self] [$commonStrings jget RUN]
                } else {
                    $logUtil putF "An Image Was Not Valid: Image Worker Event Processing terminated" [self] [$commonStrings jget RUN]
                }
            }
            $bufferedImageVector remove 0
            my jpostinc index2 1
            set message [jstr [[[[[::StringMaker new] append "Frame: "] appendint $index2] append [[::CommonLabels::getInstance] jget ELAPSED]] appendlong [$timeHelper getElapsedTNT]]]
            $logUtil putF $message [self] [$commonStrings jget RUN]
            my setRunning false
            $logUtil putF [$commonStrings jget END] [self] [$commonStrings jget RUN]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.media.image.comparison.ImageComparisonWorker} ::ImageComparisonWorker {::CapturedImageWorkerResultsListener}

namespace eval ::ImageComparisonWorker {
}


