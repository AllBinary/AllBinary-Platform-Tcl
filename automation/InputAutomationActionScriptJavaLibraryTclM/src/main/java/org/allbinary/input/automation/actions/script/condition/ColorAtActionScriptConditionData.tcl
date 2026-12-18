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

if {[info object isa class ::ColorAtActionScriptConditionData]} {
    oo::define ::ColorAtActionScriptConditionData superclass ::JObject
} else {
oo::class create ::ColorAtActionScriptConditionData {
    superclass ::JObject
}
}

oo::define ::ColorAtActionScriptConditionData {
    method initDefaults_ColorAtActionScriptConditionData {} {
    }
    method initFields_ColorAtActionScriptConditionData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData} ::ColorAtActionScriptConditionData

namespace eval ::ColorAtActionScriptConditionData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "COLOR_AT_ACTION_CONDITION_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable LOCATION_XValue {}
    variable LOCATION_XSet 0
    proc staticGet_LOCATION_X {} {
        variable LOCATION_XValue
        variable LOCATION_XSet
        if {!$LOCATION_XSet} {
            set LOCATION_XSet 1
            set LOCATION_XValue "COLOR_AT_ACTION_CONDITION_LOCATION_X"
        }
        return $LOCATION_XValue
    }
    proc staticSet_LOCATION_X {value} {
        variable LOCATION_XValue
        variable LOCATION_XSet
        set LOCATION_XSet 1
        set LOCATION_XValue $value
    }
    variable LOCATION_YValue {}
    variable LOCATION_YSet 0
    proc staticGet_LOCATION_Y {} {
        variable LOCATION_YValue
        variable LOCATION_YSet
        if {!$LOCATION_YSet} {
            set LOCATION_YSet 1
            set LOCATION_YValue "COLOR_AT_ACTION_CONDITION_LOCATION_Y"
        }
        return $LOCATION_YValue
    }
    proc staticSet_LOCATION_Y {value} {
        variable LOCATION_YValue
        variable LOCATION_YSet
        set LOCATION_YSet 1
        set LOCATION_YValue $value
    }
    variable MIN_REDValue {}
    variable MIN_REDSet 0
    proc staticGet_MIN_RED {} {
        variable MIN_REDValue
        variable MIN_REDSet
        if {!$MIN_REDSet} {
            set MIN_REDSet 1
            set MIN_REDValue "COLOR_AT_ACTION_CONDITION_MIN_RED"
        }
        return $MIN_REDValue
    }
    proc staticSet_MIN_RED {value} {
        variable MIN_REDValue
        variable MIN_REDSet
        set MIN_REDSet 1
        set MIN_REDValue $value
    }
    variable MAX_REDValue {}
    variable MAX_REDSet 0
    proc staticGet_MAX_RED {} {
        variable MAX_REDValue
        variable MAX_REDSet
        if {!$MAX_REDSet} {
            set MAX_REDSet 1
            set MAX_REDValue "COLOR_AT_ACTION_CONDITION_MAX_RED"
        }
        return $MAX_REDValue
    }
    proc staticSet_MAX_RED {value} {
        variable MAX_REDValue
        variable MAX_REDSet
        set MAX_REDSet 1
        set MAX_REDValue $value
    }
    variable MIN_GREENValue {}
    variable MIN_GREENSet 0
    proc staticGet_MIN_GREEN {} {
        variable MIN_GREENValue
        variable MIN_GREENSet
        if {!$MIN_GREENSet} {
            set MIN_GREENSet 1
            set MIN_GREENValue "COLOR_AT_ACTION_CONDITION_MIN_GREEN"
        }
        return $MIN_GREENValue
    }
    proc staticSet_MIN_GREEN {value} {
        variable MIN_GREENValue
        variable MIN_GREENSet
        set MIN_GREENSet 1
        set MIN_GREENValue $value
    }
    variable MAX_GREENValue {}
    variable MAX_GREENSet 0
    proc staticGet_MAX_GREEN {} {
        variable MAX_GREENValue
        variable MAX_GREENSet
        if {!$MAX_GREENSet} {
            set MAX_GREENSet 1
            set MAX_GREENValue "COLOR_AT_ACTION_CONDITION_MAX_GREEN"
        }
        return $MAX_GREENValue
    }
    proc staticSet_MAX_GREEN {value} {
        variable MAX_GREENValue
        variable MAX_GREENSet
        set MAX_GREENSet 1
        set MAX_GREENValue $value
    }
    variable MIN_BLUEValue {}
    variable MIN_BLUESet 0
    proc staticGet_MIN_BLUE {} {
        variable MIN_BLUEValue
        variable MIN_BLUESet
        if {!$MIN_BLUESet} {
            set MIN_BLUESet 1
            set MIN_BLUEValue "COLOR_AT_ACTION_CONDITION_MIN_BLUE"
        }
        return $MIN_BLUEValue
    }
    proc staticSet_MIN_BLUE {value} {
        variable MIN_BLUEValue
        variable MIN_BLUESet
        set MIN_BLUESet 1
        set MIN_BLUEValue $value
    }
    variable MAX_BLUEValue {}
    variable MAX_BLUESet 0
    proc staticGet_MAX_BLUE {} {
        variable MAX_BLUEValue
        variable MAX_BLUESet
        if {!$MAX_BLUESet} {
            set MAX_BLUESet 1
            set MAX_BLUEValue "COLOR_AT_ACTION_CONDITION_MAX_BLUE"
        }
        return $MAX_BLUEValue
    }
    proc staticSet_MAX_BLUE {value} {
        variable MAX_BLUEValue
        variable MAX_BLUESet
        set MAX_BLUESet 1
        set MAX_BLUEValue $value
    }
}


