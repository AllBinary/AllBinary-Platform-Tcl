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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InputAutomationServiceConsumer}

if {[info object isa class ::InputAutomationRobotServiceConsumer]} {
    oo::define ::InputAutomationRobotServiceConsumer superclass ::InputAutomationServiceConsumer
} else {
oo::class create ::InputAutomationRobotServiceConsumer {
    superclass ::InputAutomationServiceConsumer
}
}

oo::define ::InputAutomationRobotServiceConsumer {
    method initDefaults_InputAutomationRobotServiceConsumer {} {
    }
    method initFields_InputAutomationRobotServiceConsumer {} {
        return
    }
    
    constructor {bundleContext} {
        next [{::InputAutomationRobotServiceInterface} getName] $bundleContext [::InputAutomationRobotOSGIServiceVisitor new]
    }
}
jregisterclass {org.allbinary.input.automation.robot.osgi.InputAutomationRobotServiceConsumer} ::InputAutomationRobotServiceConsumer

namespace eval ::InputAutomationRobotServiceConsumer {
}


