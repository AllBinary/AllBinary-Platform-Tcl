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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

if {[info object isa class ::ProfileActionScriptOutputFactory]} {
    oo::define ::ProfileActionScriptOutputFactory superclass ::JObject
} else {
oo::class create ::ProfileActionScriptOutputFactory {
    superclass ::JObject
}
}

oo::define ::ProfileActionScriptOutputFactory {
    method initDefaults_ProfileActionScriptOutputFactory {} {
    }
    method initFields_ProfileActionScriptOutputFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.automation.module.actions.script.condition.processors.output.ProfileActionScriptOutputFactory} ::ProfileActionScriptOutputFactory

namespace eval ::ProfileActionScriptOutputFactory {
    proc getInstance {node} {
        set profileActionScriptOutputInterface {}
        if {[expr {[::DomSearchHelper::getNodeNoThrow [::ImageActionScriptOutputData::staticGet_NAME] [$node getChildNodes]] ne {}}]} {
            set profileActionScriptOutputInterface [::ImageActionScriptOutput new $node]
        } else {
            ::error [jexception Exception "No Such ActionScript Output"]
        }
        return $profileActionScriptOutputInterface
    }
}


