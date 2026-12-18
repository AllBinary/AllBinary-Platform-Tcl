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
# package org.allbinary.input.automation.module.game.test
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbstractInputAutomationWorker}

if {[info object isa class ::TestInputAutomationCaptureWorker]} {
    oo::define ::TestInputAutomationCaptureWorker superclass ::AbstractInputAutomationWorker
} else {
oo::class create ::TestInputAutomationCaptureWorker {
    superclass ::AbstractInputAutomationWorker
}
}

oo::define ::TestInputAutomationCaptureWorker {
    method initDefaults_TestInputAutomationCaptureWorker {} {
        my variable logUtil genericProfileActions MESSAGE PROCESS_DATA_WORKER_RESULTS IMAGE_AVAILABLE_SO_PROCESSING IMAGE_NOT_AVAILABLE
        set logUtil {}
        set genericProfileActions {}
        set MESSAGE {}
        set PROCESS_DATA_WORKER_RESULTS {}
        set IMAGE_AVAILABLE_SO_PROCESSING {}
        set IMAGE_NOT_AVAILABLE {}
    }
    method initFields_TestInputAutomationCaptureWorker {} {
        my jset logUtil [::LogUtil::getInstance]
        
        my jset MESSAGE "GenericInputAutomationCaptureWorker"
        my jset PROCESS_DATA_WORKER_RESULTS "processDataWorkerResults"
        my jset IMAGE_AVAILABLE_SO_PROCESSING "Image Available so processing"
        my jset IMAGE_NOT_AVAILABLE "Image Not Available"
        return
    }
    
    constructor {inputAutomationActionInterface genericProfileActions imageComparatorConstraintsInterface motionRectangleConstraintsInterface} {
        my initDefaults_TestInputAutomationCaptureWorker
        next $inputAutomationActionInterface
        my initFields_TestInputAutomationCaptureWorker
        [my jget logUtil] putF [my jget MESSAGE] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my setGenericProfileActions $genericProfileActions
    }
    

    method processDataWorkerResults {} {
        my variable logUtil PROCESS_DATA_WORKER_RESULTS
        set cacheInterface [::CapturedBufferedImagesCacheSingleton::getInstance]
        if {[expr {[[$cacheInterface keySet] size] > 0}]} {
            $logUtil putF [my jget IMAGE_AVAILABLE_SO_PROCESSING] [self] $PROCESS_DATA_WORKER_RESULTS
            set anyType [[[$cacheInterface keySet] toArray] get 0]
            set hashMap [[my getGenericProfileActions] getHashMap]
            set set [$hashMap keySet]
            set actionNameArray [$set toArray]
            set size [$actionNameArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set actionNameString [$actionNameArray get $index]
                set genericProfileAction [$hashMap get $actionNameString]
                set genericProfileActionScript [$genericProfileAction getGenericProfileActionScript]
                set vector [$genericProfileActionScript getProfileActionConditionInterfaceVector]
            }
            $cacheInterface get $anyType
        } else {
            $logUtil putF [my jget IMAGE_NOT_AVAILABLE] [self] $PROCESS_DATA_WORKER_RESULTS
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
    

    method getGenericProfileActions {} {
        return [my jget genericProfileActions]
    }
    

    method setGenericProfileActions {genericProfileActions} {
        my jset genericProfileActions $genericProfileActions
    }
}
jregisterclass {org.allbinary.input.automation.module.game.test.TestInputAutomationCaptureWorker} ::TestInputAutomationCaptureWorker

namespace eval ::TestInputAutomationCaptureWorker {
}


