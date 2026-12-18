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
# package org.allbinary.media.image.search
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::ImageComparisonSearchWorker]} {
    oo::define ::ImageComparisonSearchWorker superclass ::BasicEventHandler
} else {
oo::class create ::ImageComparisonSearchWorker {
    superclass ::BasicEventHandler
}
}

oo::define ::ImageComparisonSearchWorker {
    method initDefaults_ImageComparisonSearchWorker {} {
        my variable logUtil commonStrings imageComparisonInfoVector index running imageSearchConstraintsInterface
        set logUtil {}
        set commonStrings {}
        set imageComparisonInfoVector {}
        set index 0
        set running false
        set imageSearchConstraintsInterface {}
    }
    method initFields_ImageComparisonSearchWorker {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        return
    }
    
    constructor {imageSearchConstraintsInterface} {
        my initDefaults_ImageComparisonSearchWorker
        next
        my initFields_ImageComparisonSearchWorker
        my jset imageComparisonInfoVector [::BasicArrayListD new]
        my jset imageSearchConstraintsInterface $imageSearchConstraintsInterface
    }
    

    method onImageComparisonResultsEvent {imageComparisonResultsEvent} {
        [my jget imageComparisonInfoVector] add [$imageComparisonResultsEvent getImageComparisonResult]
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
            set imageComparisonInfo [$imageComparisonInfoVector get 0]
            $logUtil putF [jstr $imageComparisonInfo] [self] [$commonStrings jget RUN]
            set latestBufferedImage [[$imageComparisonInfo getBufferedImages] get 1]
            $imageComparisonInfoVector remove $imageComparisonInfo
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
jregisterclass {org.allbinary.media.image.search.ImageComparisonSearchWorker} ::ImageComparisonSearchWorker {::ImageComparisonResultsListener}

namespace eval ::ImageComparisonSearchWorker {
}


