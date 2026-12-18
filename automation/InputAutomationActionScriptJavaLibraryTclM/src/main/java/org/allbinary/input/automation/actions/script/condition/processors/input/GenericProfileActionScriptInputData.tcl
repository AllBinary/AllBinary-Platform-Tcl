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

if {[info object isa class ::GenericProfileActionScriptInputData]} {
    oo::define ::GenericProfileActionScriptInputData superclass ::JObject
} else {
oo::class create ::GenericProfileActionScriptInputData {
    superclass ::JObject
}
}

oo::define ::GenericProfileActionScriptInputData {
    method initDefaults_GenericProfileActionScriptInputData {} {
    }
    method initFields_GenericProfileActionScriptInputData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData} ::GenericProfileActionScriptInputData

namespace eval ::GenericProfileActionScriptInputData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable TYPEValue {}
    variable TYPESet 0
    proc staticGet_TYPE {} {
        variable TYPEValue
        variable TYPESet
        if {!$TYPESet} {
            set TYPESet 1
            set TYPEValue "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE"
        }
        return $TYPEValue
    }
    proc staticSet_TYPE {value} {
        variable TYPEValue
        variable TYPESet
        set TYPESet 1
        set TYPEValue $value
    }
    variable DELAYValue {}
    variable DELAYSet 0
    proc staticGet_DELAY {} {
        variable DELAYValue
        variable DELAYSet
        if {!$DELAYSet} {
            set DELAYSet 1
            set DELAYValue "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY"
        }
        return $DELAYValue
    }
    proc staticSet_DELAY {value} {
        variable DELAYValue
        variable DELAYSet
        set DELAYSet 1
        set DELAYValue $value
    }
}


