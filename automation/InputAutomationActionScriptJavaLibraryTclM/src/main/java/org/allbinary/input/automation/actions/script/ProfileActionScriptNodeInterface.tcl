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
# package org.allbinary.input.automation.actions.script

if {[info object isa class ::ProfileActionScriptNodeInterface]} {
    oo::define ::ProfileActionScriptNodeInterface superclass ::JObject
} else {
oo::class create ::ProfileActionScriptNodeInterface {
    superclass ::JObject
}
}

oo::define ::ProfileActionScriptNodeInterface {
    method initDefaults_ProfileActionScriptNodeInterface {} {
    }
    method initFields_ProfileActionScriptNodeInterface {} {
        return
    }
    

    method addCondition {profileActionConditionInterface} {
        ::error [jexception AbstractMethodError addCondition]
    }
    

    method removeCondition {profileActionConditionInterface} {
        ::error [jexception AbstractMethodError removeCondition]
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface} ::ProfileActionScriptNodeInterface {::DomNodeInterface ::MutableTreeNode}

namespace eval ::ProfileActionScriptNodeInterface {
}


