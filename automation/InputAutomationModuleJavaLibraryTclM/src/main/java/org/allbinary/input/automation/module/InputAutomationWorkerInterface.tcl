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

if {[info object isa class ::InputAutomationWorkerInterface]} {
    oo::define ::InputAutomationWorkerInterface superclass ::JObject
} else {
oo::class create ::InputAutomationWorkerInterface {
    superclass ::JObject
}
}

oo::define ::InputAutomationWorkerInterface {
    method initDefaults_InputAutomationWorkerInterface {} {
    }
    method initFields_InputAutomationWorkerInterface {} {
        return
    }
}
jregisterclass {org.allbinary.input.automation.module.InputAutomationWorkerInterface} ::InputAutomationWorkerInterface

namespace eval ::InputAutomationWorkerInterface {
}


