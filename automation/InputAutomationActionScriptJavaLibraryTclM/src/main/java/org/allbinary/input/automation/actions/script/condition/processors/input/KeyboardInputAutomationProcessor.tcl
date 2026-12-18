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

if {[info object isa class ::KeyboardInputAutomationProcessor]} {
    oo::define ::KeyboardInputAutomationProcessor superclass ::JObject
} else {
oo::class create ::KeyboardInputAutomationProcessor {
    superclass ::JObject
}
}

oo::define ::KeyboardInputAutomationProcessor {
    method initDefaults_KeyboardInputAutomationProcessor {} {
    }
    method initFields_KeyboardInputAutomationProcessor {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardInputAutomationProcessor} ::KeyboardInputAutomationProcessor

namespace eval ::KeyboardInputAutomationProcessor {
    proc process {keyActionScriptInputInterface} {
        set logUtil [::LogUtil::getInstance]
        set commonStrings [::CommonStrings::getInstance]
        $logUtil putF [string cat [[::CommonLabels::getInstance] jget START] [jstr $keyActionScriptInputInterface]] "KeyInputAutomationProcessor" [$commonStrings jget PROCESS]
        set inputRobotInterface [$keyActionScriptInputInterface getInputRobotInterface]
        set integer [$keyActionScriptInputInterface getKeyArray]
        if {[expr {[$keyActionScriptInputInterface getDelayBetweenKeys] == 0}]} {
            for {set index 0} {[expr {$index < [[$keyActionScriptInputInterface getKeyArray] length]}]} {jpostincr index 1} {
                if {[$keyActionScriptInputInterface isPress]} {
                    $inputRobotInterface keyPress [$integer get $index]
                }
            }
            ::Thread::sleep [$keyActionScriptInputInterface getTime]
            for {set index [jint [expr {[[$keyActionScriptInputInterface getKeyArray] length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
                if {[$keyActionScriptInputInterface isRelease]} {
                    $inputRobotInterface keyRelease [$integer get $index]
                }
            }
        } else {
            for {set index 0} {[expr {$index < [[$keyActionScriptInputInterface getKeyArray] length]}]} {jpostincr index 1} {
                if {[$keyActionScriptInputInterface isPress]} {
                    $inputRobotInterface keyPress [$integer get $index]
                }
                ::Thread::sleep [$keyActionScriptInputInterface getTime]
                if {[$keyActionScriptInputInterface isRelease]} {
                    $inputRobotInterface keyRelease [$integer get $index]
                }
                set timeHelper [::TimeDelayHelper new [$keyActionScriptInputInterface getDelayBetweenKeys]]
                set toLong 0
                while {[expr {[expr {![$timeHelper isTimeTNT]}] || [expr {$toLong > 6000}]}]} {
                    jpostincr toLong 1
                    ::Thread::sleep 50
                }
            }
        }
    }
}


