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

if {[info object isa class ::KeyboardActionScriptInputData]} {
    oo::define ::KeyboardActionScriptInputData superclass ::JObject
} else {
oo::class create ::KeyboardActionScriptInputData {
    superclass ::JObject
}
}

oo::define ::KeyboardActionScriptInputData {
    method initDefaults_KeyboardActionScriptInputData {} {
    }
    method initFields_KeyboardActionScriptInputData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData} ::KeyboardActionScriptInputData

namespace eval ::KeyboardActionScriptInputData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "KEY_ACTION_INPUT_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable KEYValue {}
    variable KEYSet 0
    proc staticGet_KEY {} {
        variable KEYValue
        variable KEYSet
        if {!$KEYSet} {
            set KEYSet 1
            set KEYValue "KEY_ACTION_INPUT_KEY"
        }
        return $KEYValue
    }
    proc staticSet_KEY {value} {
        variable KEYValue
        variable KEYSet
        set KEYSet 1
        set KEYValue $value
    }
    variable DELAY_BETWEEN_KEYSValue {}
    variable DELAY_BETWEEN_KEYSSet 0
    proc staticGet_DELAY_BETWEEN_KEYS {} {
        variable DELAY_BETWEEN_KEYSValue
        variable DELAY_BETWEEN_KEYSSet
        if {!$DELAY_BETWEEN_KEYSSet} {
            set DELAY_BETWEEN_KEYSSet 1
            set DELAY_BETWEEN_KEYSValue "KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS"
        }
        return $DELAY_BETWEEN_KEYSValue
    }
    proc staticSet_DELAY_BETWEEN_KEYS {value} {
        variable DELAY_BETWEEN_KEYSValue
        variable DELAY_BETWEEN_KEYSSet
        set DELAY_BETWEEN_KEYSSet 1
        set DELAY_BETWEEN_KEYSValue $value
    }
    variable PRESSValue {}
    variable PRESSSet 0
    proc staticGet_PRESS {} {
        variable PRESSValue
        variable PRESSSet
        if {!$PRESSSet} {
            set PRESSSet 1
            set PRESSValue "KEY_ACTION_INPUT_PRESS"
        }
        return $PRESSValue
    }
    proc staticSet_PRESS {value} {
        variable PRESSValue
        variable PRESSSet
        set PRESSSet 1
        set PRESSValue $value
    }
    variable RELEASEValue {}
    variable RELEASESet 0
    proc staticGet_RELEASE {} {
        variable RELEASEValue
        variable RELEASESet
        if {!$RELEASESet} {
            set RELEASESet 1
            set RELEASEValue "KEY_ACTION_INPUT_RELEASE"
        }
        return $RELEASEValue
    }
    proc staticSet_RELEASE {value} {
        variable RELEASEValue
        variable RELEASESet
        set RELEASESet 1
        set RELEASEValue $value
    }
}


