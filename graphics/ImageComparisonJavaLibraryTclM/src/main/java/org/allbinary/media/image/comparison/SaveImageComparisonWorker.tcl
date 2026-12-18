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

if {[info object isa class ::SaveImageComparisonWorker]} {
    oo::define ::SaveImageComparisonWorker superclass ::JObject
} else {
oo::class create ::SaveImageComparisonWorker {
    superclass ::JObject
}
}

oo::define ::SaveImageComparisonWorker {
    method initDefaults_SaveImageComparisonWorker {} {
        my variable logUtil commonStrings running imageComparisonInfoVector
        set logUtil {}
        set commonStrings {}
        set running false
        set imageComparisonInfoVector {}
    }
    method initFields_SaveImageComparisonWorker {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        my jset imageComparisonInfoVector [::BasicArrayListD new]
        return
    }
    
    constructor {} {
        my initDefaults_SaveImageComparisonWorker
        next
        my initFields_SaveImageComparisonWorker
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
            [::ComparisonImageInputOutput new] save $imageComparisonInfo [$imageComparisonInfo getFrameTwo]
            $imageComparisonInfoVector remove $imageComparisonInfo
            $logUtil putF [string cat [[::CommonLabels::getInstance] jget ELAPSED] [jstr [$timeHelper getElapsedTNT]]] [self] [$commonStrings jget RUN]
            $logUtil putF [$commonStrings jget END] [self] [$commonStrings jget RUN]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.media.image.comparison.SaveImageComparisonWorker} ::SaveImageComparisonWorker {::ImageComparisonResultsListener}

namespace eval ::SaveImageComparisonWorker {
}


