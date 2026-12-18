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
# package org.allbinary.input.automation.actions.script.condition.processors

if {[info object isa class ::GenericProfileActionScriptProcessorData]} {
    oo::define ::GenericProfileActionScriptProcessorData superclass ::JObject
} else {
oo::class create ::GenericProfileActionScriptProcessorData {
    superclass ::JObject
}
}

oo::define ::GenericProfileActionScriptProcessorData {
    method initDefaults_GenericProfileActionScriptProcessorData {} {
    }
    method initFields_GenericProfileActionScriptProcessorData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.GenericProfileActionScriptProcessorData} ::GenericProfileActionScriptProcessorData

namespace eval ::GenericProfileActionScriptProcessorData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "GENERIC_CONFIGURATION_PROFILE_ACTION_PROCESSOR_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
}


