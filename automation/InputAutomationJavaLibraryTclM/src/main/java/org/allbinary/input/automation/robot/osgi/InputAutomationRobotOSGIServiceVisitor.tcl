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
# package org.allbinary.input.automation.robot.osgi

if {[info object isa class ::InputAutomationRobotOSGIServiceVisitor]} {
    oo::define ::InputAutomationRobotOSGIServiceVisitor superclass ::JObject
} else {
oo::class create ::InputAutomationRobotOSGIServiceVisitor {
    superclass ::JObject
}
}

oo::define ::InputAutomationRobotOSGIServiceVisitor {
    method initDefaults_InputAutomationRobotOSGIServiceVisitor {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_InputAutomationRobotOSGIServiceVisitor {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_InputAutomationRobotOSGIServiceVisitor
        next
        my initFields_InputAutomationRobotOSGIServiceVisitor
    }
    
    method visit {args} {
        if {[llength $args] == 1 && [joverload $args {Any}]} {
            lassign $args anyType
        return [my visit $anyType]
            return
        }
        if {[llength $args] == 1 && [joverload $args {OSGIServiceInterface}]} {
            lassign $args osgiServiceInterface
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] "visit"
            set inputAutomationRobotServiceInterface $osgiServiceInterface
            set inputRobotInterfaceArray [$inputAutomationRobotServiceInterface getInputRobotInterfaceArray]
            for {set index 0} {[expr {$index < [$inputRobotInterfaceArray length]}]} {jpostincr index 1} {
                $logUtil putF [string cat "Adding: " [[$inputRobotInterfaceArray get $index] getName]] [self] "visit"
                [::InputRobotFactory::getInstance] add [$inputRobotInterfaceArray get $index]
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "visit" $e
            return false
        }
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.input.automation.robot.osgi.InputAutomationRobotOSGIServiceVisitor} ::InputAutomationRobotOSGIServiceVisitor {::OSGIServiceVisitorInterface}

namespace eval ::InputAutomationRobotOSGIServiceVisitor {
}


