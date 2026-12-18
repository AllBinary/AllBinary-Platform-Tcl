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
# package org.allbinary.input.automation.actions.script.condition.processors

if {[info object isa class ::ProfileActionScriptProcessorInterface]} {
    oo::define ::ProfileActionScriptProcessorInterface superclass ::JObject
} else {
oo::class create ::ProfileActionScriptProcessorInterface {
    superclass ::JObject
}
}

oo::define ::ProfileActionScriptProcessorInterface {
    method initDefaults_ProfileActionScriptProcessorInterface {} {
    }
    method initFields_ProfileActionScriptProcessorInterface {} {
        return
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface} ::ProfileActionScriptProcessorInterface {::CustomTreeNodeInterface ::DomNodeInterface ::MutableTreeNode ::ProfileActionScriptItemInterface}

namespace eval ::ProfileActionScriptProcessorInterface {
}


