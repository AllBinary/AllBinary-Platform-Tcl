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
# package org.allbinary.input.automation.actions.script.condition

if {[info object isa class ::ProfileActionScriptConditionFactory]} {
    oo::define ::ProfileActionScriptConditionFactory superclass ::JObject
} else {
oo::class create ::ProfileActionScriptConditionFactory {
    superclass ::JObject
}
}

oo::define ::ProfileActionScriptConditionFactory {
    method initDefaults_ProfileActionScriptConditionFactory {} {
    }
    method initFields_ProfileActionScriptConditionFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory} ::ProfileActionScriptConditionFactory

namespace eval ::ProfileActionScriptConditionFactory {
    proc getInstance {node} {
        set profileActionScriptConditionInterface {}
        if {[expr {[::DomSearchHelper::getNodeNoThrow [::ColorAtActionScriptConditionData::staticGet_NAME] [$node getChildNodes]] ne {}}]} {
            set profileActionScriptConditionInterface [::ColorAtActionScriptCondition new $node]
        } elseif {[expr {[::DomSearchHelper::getNodeNoThrow [::TimeIntervalActionScriptConditionData::staticGet_NAME] [$node getChildNodes]] ne {}}]} {
            set profileActionScriptConditionInterface [::TimeIntervalActionScriptCondition new $node]
        } elseif {[expr {[::DomSearchHelper::getNodeNoThrow [::AlwaysActionScriptConditionData::staticGet_NAME] [$node getChildNodes]] ne {}}]} {
            set profileActionScriptConditionInterface [::AlwaysActionScriptCondition new $node]
        }
        return $profileActionScriptConditionInterface
    }
}


