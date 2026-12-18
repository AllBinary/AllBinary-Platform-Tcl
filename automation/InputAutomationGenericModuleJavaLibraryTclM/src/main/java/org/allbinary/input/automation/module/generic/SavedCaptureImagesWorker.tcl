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
# package org.allbinary.input.automation.module.generic
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicEventHandler}

if {[info object isa class ::SavedCaptureImagesWorker]} {
    oo::define ::SavedCaptureImagesWorker superclass ::BasicEventHandler
} else {
oo::class create ::SavedCaptureImagesWorker {
    superclass ::BasicEventHandler
}
}

oo::define ::SavedCaptureImagesWorker {
    method initDefaults_SavedCaptureImagesWorker {} {
        my variable logUtil commonStrings running screenScavangerRobot savedCaptureGenericProfileDataWorkerType
        set logUtil {}
        set commonStrings {}
        set running false
        set screenScavangerRobot {}
        set savedCaptureGenericProfileDataWorkerType {}
    }
    method initFields_SavedCaptureImagesWorker {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        return
    }
    
    constructor {savedCaptureGenericProfileDataWorkerType} {
        my initDefaults_SavedCaptureImagesWorker
        next
        my initFields_SavedCaptureImagesWorker
        my jset savedCaptureGenericProfileDataWorkerType $savedCaptureGenericProfileDataWorkerType
        my jset screenScavangerRobot [::ScreenScavangerRobot new]
        ::SavedCaptureImagesWorker::staticSet_index [::ProcessingFrameIndexFactory::next]
    }
    

    method setThread {thread} {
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
            while {[my isRunning]} {
                $timeHelper setStartTimeTNT
                set frame [::SavedCaptureImagesWorker::staticGet_index]
                set filePathStringBuffer [::StringMaker new]
                $filePathStringBuffer append [[my jget savedCaptureGenericProfileDataWorkerType] getPath]
                $filePathStringBuffer append [::LongUtil::fillIn [jstr $frame]]
                $filePathStringBuffer append [[[::MediaDataFactory::getInstance] jget JPG] getExtension]
                set filePath [jstr $filePathStringBuffer]
                $logUtil putF [string cat "Loading Image File Path: " $filePath] [self] [$commonStrings jget RUN]
                set file [::File new $filePath]
                if {[$file isFile]} {
                    set bufferedImage [::ImageIO::read $file]
                    jstaticinc ::SavedCaptureImagesWorker index 1 true
                    [::CapturedBufferedImagesCacheSingleton::getInstance] add [::BufferedImageFrameCacheable new $bufferedImage $frame]
                    set capturedImageEvent [::CapturedImageWorkerResultsEvent new [self] $frame $bufferedImage]
                    my fireEvent $capturedImageEvent
                } else {
                    $logUtil putF [string cat "Could Not Load File: " $filePath] [self] [$commonStrings jget RUN]
                }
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
jregisterclass {org.allbinary.input.automation.module.generic.SavedCaptureImagesWorker} ::SavedCaptureImagesWorker {::CaptureWorkerInterface}

namespace eval ::SavedCaptureImagesWorker {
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


