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

if {[info object isa class ::InputAutomationActionInterface]} {
    oo::define ::InputAutomationActionInterface superclass ::JObject
} else {
oo::class create ::InputAutomationActionInterface {
    superclass ::JObject
}
}

oo::define ::InputAutomationActionInterface {
    method initDefaults_InputAutomationActionInterface {} {
    }
    method initFields_InputAutomationActionInterface {} {
        return
    }
}
jregisterclass {org.allbinary.input.automation.module.InputAutomationActionInterface} ::InputAutomationActionInterface

namespace eval ::InputAutomationActionInterface {
}


