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

if {[info object isa class ::ProfileActionScriptInputFactory]} {
    oo::define ::ProfileActionScriptInputFactory superclass ::JObject
} else {
oo::class create ::ProfileActionScriptInputFactory {
    superclass ::JObject
}
}

oo::define ::ProfileActionScriptInputFactory {
    method initDefaults_ProfileActionScriptInputFactory {} {
    }
    method initFields_ProfileActionScriptInputFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputFactory} ::ProfileActionScriptInputFactory

namespace eval ::ProfileActionScriptInputFactory {
    proc getInstance {node} {
        set profileActionScriptInputInterface {}
        if {[expr {[::DomSearchHelper::getNodeNoThrow [::KeyboardActionScriptInputData::staticGet_NAME] [$node getChildNodes]] ne {}}]} {
            set profileActionScriptInputInterface [::KeyboardActionScriptInput new $node]
        } elseif {[expr {[::DomSearchHelper::getNodeNoThrow [::MouseActionScriptInputData::staticGet_NAME] [$node getChildNodes]] ne {}}]} {
            set profileActionScriptInputInterface [::MouseActionScriptInput new $node]
        } else {
            ::error [jexception Exception "No Such ActionScript Input"]
        }
        return $profileActionScriptInputInterface
    }
}


