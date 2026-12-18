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

if {[info object isa class ::GenericProfileActionScriptOutputData]} {
    oo::define ::GenericProfileActionScriptOutputData superclass ::JObject
} else {
oo::class create ::GenericProfileActionScriptOutputData {
    superclass ::JObject
}
}

oo::define ::GenericProfileActionScriptOutputData {
    method initDefaults_GenericProfileActionScriptOutputData {} {
    }
    method initFields_GenericProfileActionScriptOutputData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.module.actions.script.condition.processors.output.GenericProfileActionScriptOutputData} ::GenericProfileActionScriptOutputData

namespace eval ::GenericProfileActionScriptOutputData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_NAME"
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
            set TYPEValue "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_TYPE"
        }
        return $TYPEValue
    }
    proc staticSet_TYPE {value} {
        variable TYPEValue
        variable TYPESet
        set TYPESet 1
        set TYPEValue $value
    }
}


