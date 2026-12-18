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

if {[info object isa class ::AlwaysActionScriptConditionData]} {
    oo::define ::AlwaysActionScriptConditionData superclass ::JObject
} else {
oo::class create ::AlwaysActionScriptConditionData {
    superclass ::JObject
}
}

oo::define ::AlwaysActionScriptConditionData {
    method initDefaults_AlwaysActionScriptConditionData {} {
    }
    method initFields_AlwaysActionScriptConditionData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionData} ::AlwaysActionScriptConditionData

namespace eval ::AlwaysActionScriptConditionData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "ALWAYS_ACTION_CONDITION_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable IS_ONValue {}
    variable IS_ONSet 0
    proc staticGet_IS_ON {} {
        variable IS_ONValue
        variable IS_ONSet
        if {!$IS_ONSet} {
            set IS_ONSet 1
            set IS_ONValue "ALWAYS_ACTION_CONDITION_IS_ON"
        }
        return $IS_ONValue
    }
    proc staticSet_IS_ON {value} {
        variable IS_ONValue
        variable IS_ONSet
        set IS_ONSet 1
        set IS_ONValue $value
    }
}


