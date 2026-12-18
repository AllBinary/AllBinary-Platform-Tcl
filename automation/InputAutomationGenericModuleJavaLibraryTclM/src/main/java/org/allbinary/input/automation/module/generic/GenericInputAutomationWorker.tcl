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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbstractInputAutomationWorker}

if {[info object isa class ::GenericInputAutomationWorker]} {
    oo::define ::GenericInputAutomationWorker superclass ::AbstractInputAutomationWorker
} else {
oo::class create ::GenericInputAutomationWorker {
    superclass ::AbstractInputAutomationWorker
}
}

oo::define ::GenericInputAutomationWorker {
    method initDefaults_GenericInputAutomationWorker {} {
        my variable logUtil PROCESS_DATA_WORKER_RESULTS lastFrame frame genericProfile
        set logUtil {}
        set PROCESS_DATA_WORKER_RESULTS {}
        set lastFrame {}
        set frame {}
        set genericProfile {}
    }
    method initFields_GenericInputAutomationWorker {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset PROCESS_DATA_WORKER_RESULTS "processDataWorkerResults"
        my jset lastFrame [expr {-1}]
        
        
        return
    }
    
    constructor {inputAutomationActionInterface genericProfile motionRectangleConstraintsInterface imageComparatorConstraintsInterface} {
        my initDefaults_GenericInputAutomationWorker
        next $inputAutomationActionInterface
        my initFields_GenericInputAutomationWorker
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my setCaptureWorker [::GenericProfileCaptureWorkerFactory::getInstance $genericProfile]
        my setInputAutomationActionInterface $inputAutomationActionInterface
        my setImageComparisonWorker [::ImageComparisonWorker new $imageComparatorConstraintsInterface]
        my setMotionRectanglesWorker [::MotionRectanglesWorker new $motionRectangleConstraintsInterface]
        my setGenericProfile $genericProfile
        set vector [[my getGenericProfile] getGenericProfileDataWorkerTypeVector]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set genericProfileDataWorkerType [$vector get $index]
            [my jget logUtil] putF [string cat "Adding Listener: " [jstr $genericProfileDataWorkerType]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            if {[expr {$genericProfileDataWorkerType eq [::GenericProfileDataWorkerType::staticGet_COMPARISON]}]} {
                [my getCaptureWorker] addListenerInterface [my getImageComparisonWorker]
            } elseif {[expr {$genericProfileDataWorkerType eq [::GenericProfileDataWorkerType::staticGet_MOTION]}]} {
                [my getImageComparisonWorker] addListenerInterface [my getMotionRectanglesWorker]
            }
        }
    }
    

    method processDataWorkerResults {} {
        my variable logUtil PROCESS_DATA_WORKER_RESULTS lastFrame
        $logUtil putF [[my jget commonStrings] jget START] [self] $PROCESS_DATA_WORKER_RESULTS
        my waitForDataWorkers
        set cacheInterface [::CapturedBufferedImagesCacheSingleton::getInstance]
        set keyArray [[$cacheInterface keySet] toArray]
        if {[expr {[$keyArray length] > 0}]} {
            $logUtil putF "Image Available" [self] $PROCESS_DATA_WORKER_RESULTS
            my setFrame [$keyArray get [jint [expr {[$keyArray length] - 1}]]]
            if {[expr {[my getFrame] > $lastFrame}]} {
                $logUtil putF [string cat "Processing new frame: " [jstr [my getFrame]]] [self] $PROCESS_DATA_WORKER_RESULTS
                set hashMap [[[my getGenericProfile] getGenericProfileActions] getHashMap]
                set set [$hashMap keySet]
                $logUtil putF [string cat [string cat "Processing " [jstr [$set size]]] "Actions"] [self] $PROCESS_DATA_WORKER_RESULTS
                set actionNameArray [$set toArray]
                set size [$actionNameArray length]
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set actionNameString [$actionNameArray get $index]
                    $logUtil putF [string cat "Processing Action: " $actionNameString] [self] $PROCESS_DATA_WORKER_RESULTS
                    set genericProfileAction [$hashMap get $actionNameString]
                    set genericProfileActionScript [$genericProfileAction getGenericProfileActionScript]
                    set vector [$genericProfileActionScript getProfileActionConditionInterfaceVector]
                    ::CaptureWorkerUtil::processProfileActionConditions $vector [my getFrame]
                }
                my jset lastFrame [my getFrame]
            }
        } else {
            $logUtil putF "Image Not Available" [self] $PROCESS_DATA_WORKER_RESULTS
        }
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget PROCESS]
        my startDataWorkers
        my processDataWorkerResults
            return
        }
        return [next {*}$args]
    }
    

    method getGenericProfile {} {
        return [my jget genericProfile]
    }
    

    method setGenericProfile {genericProfile} {
        my jset genericProfile $genericProfile
    }
    

    method getFrame {} {
        return [my jget frame]
    }
    

    method setFrame {frame} {
        my jset frame $frame
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.GenericInputAutomationWorker} ::GenericInputAutomationWorker

namespace eval ::GenericInputAutomationWorker {
}


