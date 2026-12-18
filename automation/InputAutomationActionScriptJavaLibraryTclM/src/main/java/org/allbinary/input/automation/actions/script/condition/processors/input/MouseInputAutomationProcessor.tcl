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
# package org.allbinary.input.automation.actions.script.condition.processors.input

if {[info object isa class ::MouseInputAutomationProcessor]} {
    oo::define ::MouseInputAutomationProcessor superclass ::JObject
} else {
oo::class create ::MouseInputAutomationProcessor {
    superclass ::JObject
}
}

oo::define ::MouseInputAutomationProcessor {
    method initDefaults_MouseInputAutomationProcessor {} {
    }
    method initFields_MouseInputAutomationProcessor {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.MouseInputAutomationProcessor} ::MouseInputAutomationProcessor

namespace eval ::MouseInputAutomationProcessor {
    proc process {mouseActionScriptInputInterface} {
        set logUtil [::LogUtil::getInstance]
        set commonStrings [::CommonStrings::getInstance]
        $logUtil putF [jstr [[[[[::StringMaker new] append "Start - Processing Mouse Input at: "] append [jstr [$mouseActionScriptInputInterface getPoint]]] append " clicks: "] appendint [$mouseActionScriptInputInterface getButtonClicks]]] "MouseInputAutomationProcessor" [$commonStrings jget PROCESS]
        set inputRobotInterface [$mouseActionScriptInputInterface getInputRobotInterface]
        if {[expr {[expr {[[$mouseActionScriptInputInterface getPoint] jget x] != [expr {-1}]}] && [expr {[[$mouseActionScriptInputInterface getPoint] jget y] != [expr {-1}]}]}]} {
            $inputRobotInterface mouseMove [$mouseActionScriptInputInterface getPoint]
        }
        ::Thread::sleep [$mouseActionScriptInputInterface getTime]
        if {[expr {[$mouseActionScriptInputInterface getButtonClicks] != 0}]} {
            $inputRobotInterface mousePress [$mouseActionScriptInputInterface getButtonClicks]
            ::Thread::sleep [$mouseActionScriptInputInterface getTime]
            $inputRobotInterface mouseRelease [$mouseActionScriptInputInterface getButtonClicks]
        }
        ::Thread::sleep [$mouseActionScriptInputInterface getTime]
    }
}


