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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

if {[info object isa class ::GenericProfileActionsData]} {
    oo::define ::GenericProfileActionsData superclass ::JObject
} else {
oo::class create ::GenericProfileActionsData {
    superclass ::JObject
}
}

oo::define ::GenericProfileActionsData {
    method initDefaults_GenericProfileActionsData {} {
    }
    method initFields_GenericProfileActionsData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsData} ::GenericProfileActionsData

namespace eval ::GenericProfileActionsData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "GENERIC_CONFIGURATION_PROFILE_ACTIONS_NAME"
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


