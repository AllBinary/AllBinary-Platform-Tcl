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

if {[info object isa class ::ScreenCaptureImagesWorker]} {
    oo::define ::ScreenCaptureImagesWorker superclass ::BasicEventHandler
} else {
oo::class create ::ScreenCaptureImagesWorker {
    superclass ::BasicEventHandler
}
}

oo::define ::ScreenCaptureImagesWorker {
    method initDefaults_ScreenCaptureImagesWorker {} {
        my variable logUtil commonStrings running screenScavangerRobot
        set logUtil {}
        set commonStrings {}
        set running false
        set screenScavangerRobot {}
    }
    method initFields_ScreenCaptureImagesWorker {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_ScreenCaptureImagesWorker
        next
        my initFields_ScreenCaptureImagesWorker
        my jset screenScavangerRobot [::ScreenScavangerRobot new]
        ::ScreenCaptureImagesWorker::staticSet_index [::ProcessingFrameIndexFactory::next]
    }
    

    method isRunning {} {
        return [my jget running]
    }
    

    method setRunning {running} {
        my jset running $running
    }
    

    method setThread {thread} {
    }
    

    method run {} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget RUN]
            my setRunning true
            set timeHelper [::TimeDelayHelper new 1000]
            while {[my isRunning]} {
                $timeHelper setStartTimeTNT
                set bufferedImage [[[my jget screenScavangerRobot] getScreenAsBufferedImages] get 0]
                set frame [::ScreenCaptureImagesWorker::staticGet_index]
                jstaticinc ::ScreenCaptureImagesWorker index 1 true
                [::CapturedBufferedImagesCacheSingleton::getInstance] add [::BufferedImageFrameCacheable new $bufferedImage $frame]
                set capturedImageEvent [::CapturedImageWorkerResultsEvent new [self] $frame $bufferedImage]
                my fireEvent $capturedImageEvent
                $logUtil putF [string cat [[::CommonLabels::getInstance] jget ELAPSED] [jstr [$timeHelper getElapsedTNT]]] [self] [$commonStrings jget RUN]
                my setRunning false
            }
            $logUtil putF [$commonStrings jget END] [self] [$commonStrings jget RUN]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker} ::ScreenCaptureImagesWorker {::CaptureWorkerInterface}

namespace eval ::ScreenCaptureImagesWorker {
    variable indexValue {}
    variable indexSet 0
    proc staticGet_index {} {
        variable indexValue
        variable indexSet
        if {!$indexSet} {
            set indexSet 1
            set indexValue 0
        }
        return $indexValue
    }
    proc staticSet_index {value} {
        variable indexValue
        variable indexSet
        set indexSet 1
        set indexValue $value
    }
}


