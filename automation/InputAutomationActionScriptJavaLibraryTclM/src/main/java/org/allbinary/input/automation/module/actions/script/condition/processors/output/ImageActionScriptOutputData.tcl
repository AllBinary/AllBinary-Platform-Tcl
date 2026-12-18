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

if {[info object isa class ::ImageActionScriptOutputData]} {
    oo::define ::ImageActionScriptOutputData superclass ::JObject
} else {
oo::class create ::ImageActionScriptOutputData {
    superclass ::JObject
}
}

oo::define ::ImageActionScriptOutputData {
    method initDefaults_ImageActionScriptOutputData {} {
    }
    method initFields_ImageActionScriptOutputData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData} ::ImageActionScriptOutputData

namespace eval ::ImageActionScriptOutputData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "IMAGE_ACTION_OUTPUT_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable SAVEValue {}
    variable SAVESet 0
    proc staticGet_SAVE {} {
        variable SAVEValue
        variable SAVESet
        if {!$SAVESet} {
            set SAVESet 1
            set SAVEValue "SAVE_IMAGE_ACTION_OUTPUT_NAME"
        }
        return $SAVEValue
    }
    proc staticSet_SAVE {value} {
        variable SAVEValue
        variable SAVESet
        set SAVESet 1
        set SAVEValue $value
    }
    variable DISPLAYValue {}
    variable DISPLAYSet 0
    proc staticGet_DISPLAY {} {
        variable DISPLAYValue
        variable DISPLAYSet
        if {!$DISPLAYSet} {
            set DISPLAYSet 1
            set DISPLAYValue "DISPLAY_IMAGE_ACTION_OUTPUT_NAME"
        }
        return $DISPLAYValue
    }
    proc staticSet_DISPLAY {value} {
        variable DISPLAYValue
        variable DISPLAYSet
        set DISPLAYSet 1
        set DISPLAYValue $value
    }
    variable TYPEValue {}
    variable TYPESet 0
    proc staticGet_TYPE {} {
        variable TYPEValue
        variable TYPESet
        if {!$TYPESet} {
            set TYPESet 1
            set TYPEValue "TYPE_IMAGE_ACTION_OUTPUT_NAME"
        }
        return $TYPEValue
    }
    proc staticSet_TYPE {value} {
        variable TYPEValue
        variable TYPESet
        set TYPESet 1
        set TYPEValue $value
    }
    variable TYPESValue {}
    variable TYPESSet 0
    proc staticGet_TYPES {} {
        variable TYPESValue
        variable TYPESSet
        if {!$TYPESSet} {
            set TYPESSet 1
            set TYPESValue "TYPES_IMAGE_ACTION_OUTPUT_NAME"
        }
        return $TYPESValue
    }
    proc staticSet_TYPES {value} {
        variable TYPESValue
        variable TYPESSet
        set TYPESSet 1
        set TYPESValue $value
    }
}


