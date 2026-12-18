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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbstractInputAutomationWorker}

if {[info object isa class ::TestInputAutomationActionWorker]} {
    oo::define ::TestInputAutomationActionWorker superclass ::AbstractInputAutomationWorker
} else {
oo::class create ::TestInputAutomationActionWorker {
    superclass ::AbstractInputAutomationWorker
}
}

oo::define ::TestInputAutomationActionWorker {
    method initDefaults_TestInputAutomationActionWorker {} {
        my variable logUtil sleep
        set logUtil {}
        set sleep 0
    }
    method initFields_TestInputAutomationActionWorker {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {sleep inputAutomationActionInterface imageComparatorConstraintsInterface motionRectangleConstraintsInterface} {
        my initDefaults_TestInputAutomationActionWorker
        next $inputAutomationActionInterface
        my initFields_TestInputAutomationActionWorker
        [my jget logUtil] putF "BasicTestAttackWorder" [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my jset sleep $sleep
    }
    

    method processBetweenWorkers {} {
        ::Thread::sleep 2000
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        my variable sleep
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget PROCESS]
        set hashtable [[::InputRobotFactory::getInstance] get]
        set set [$hashtable keySet]
        set inputTypeNameArray [$set toArray]
        set size [$inputTypeNameArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set inputTypeNameString [$inputTypeNameArray get $index]
            set robot [$hashtable get $inputTypeNameString]
            if {[expr {$sleep > 0}]} {
                ::Thread::sleep $sleep
            }
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.input.automation.module.TestInputAutomationActionWorker} ::TestInputAutomationActionWorker

namespace eval ::TestInputAutomationActionWorker {
}


