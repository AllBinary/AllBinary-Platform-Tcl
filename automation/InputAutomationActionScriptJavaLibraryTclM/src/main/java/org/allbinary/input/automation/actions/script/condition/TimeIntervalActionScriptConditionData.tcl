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

if {[info object isa class ::TimeIntervalActionScriptConditionData]} {
    oo::define ::TimeIntervalActionScriptConditionData superclass ::JObject
} else {
oo::class create ::TimeIntervalActionScriptConditionData {
    superclass ::JObject
}
}

oo::define ::TimeIntervalActionScriptConditionData {
    method initDefaults_TimeIntervalActionScriptConditionData {} {
    }
    method initFields_TimeIntervalActionScriptConditionData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionData} ::TimeIntervalActionScriptConditionData

namespace eval ::TimeIntervalActionScriptConditionData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "TIME_INTERVAL_ACTION_CONDITION_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable TIMEValue {}
    variable TIMESet 0
    proc staticGet_TIME {} {
        variable TIMEValue
        variable TIMESet
        if {!$TIMESet} {
            set TIMESet 1
            set TIMEValue "TIME_INTERVAL_ACTION_CONDITION_TIME"
        }
        return $TIMEValue
    }
    proc staticSet_TIME {value} {
        variable TIMEValue
        variable TIMESet
        set TIMESet 1
        set TIMEValue $value
    }
}


