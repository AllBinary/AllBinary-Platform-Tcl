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

if {[info object isa class ::MouseActionScriptInputData]} {
    oo::define ::MouseActionScriptInputData superclass ::JObject
} else {
oo::class create ::MouseActionScriptInputData {
    superclass ::JObject
}
}

oo::define ::MouseActionScriptInputData {
    method initDefaults_MouseActionScriptInputData {} {
    }
    method initFields_MouseActionScriptInputData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData} ::MouseActionScriptInputData

namespace eval ::MouseActionScriptInputData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "MOUSE_ACTION_INPUT_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable BUTTONSValue {}
    variable BUTTONSSet 0
    proc staticGet_BUTTONS {} {
        variable BUTTONSValue
        variable BUTTONSSet
        if {!$BUTTONSSet} {
            set BUTTONSSet 1
            set BUTTONSValue "MOUSE_ACTION_INPUT_BUTTONS"
        }
        return $BUTTONSValue
    }
    proc staticSet_BUTTONS {value} {
        variable BUTTONSValue
        variable BUTTONSSet
        set BUTTONSSet 1
        set BUTTONSValue $value
    }
    variable MOVEValue {}
    variable MOVESet 0
    proc staticGet_MOVE {} {
        variable MOVEValue
        variable MOVESet
        if {!$MOVESet} {
            set MOVESet 1
            set MOVEValue "MOUSE_ACTION_INPUT_MOVE"
        }
        return $MOVEValue
    }
    proc staticSet_MOVE {value} {
        variable MOVEValue
        variable MOVESet
        set MOVESet 1
        set MOVEValue $value
    }
    variable MOVE_XValue {}
    variable MOVE_XSet 0
    proc staticGet_MOVE_X {} {
        variable MOVE_XValue
        variable MOVE_XSet
        if {!$MOVE_XSet} {
            set MOVE_XSet 1
            set MOVE_XValue "MOUSE_ACTION_INPUT_MOVE_X"
        }
        return $MOVE_XValue
    }
    proc staticSet_MOVE_X {value} {
        variable MOVE_XValue
        variable MOVE_XSet
        set MOVE_XSet 1
        set MOVE_XValue $value
    }
    variable MOVE_YValue {}
    variable MOVE_YSet 0
    proc staticGet_MOVE_Y {} {
        variable MOVE_YValue
        variable MOVE_YSet
        if {!$MOVE_YSet} {
            set MOVE_YSet 1
            set MOVE_YValue "MOUSE_ACTION_INPUT_MOVE_Y"
        }
        return $MOVE_YValue
    }
    proc staticSet_MOVE_Y {value} {
        variable MOVE_YValue
        variable MOVE_YSet
        set MOVE_YSet 1
        set MOVE_YValue $value
    }
}


