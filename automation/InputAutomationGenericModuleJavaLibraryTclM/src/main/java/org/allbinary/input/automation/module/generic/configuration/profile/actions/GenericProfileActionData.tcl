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

if {[info object isa class ::GenericProfileActionData]} {
    oo::define ::GenericProfileActionData superclass ::JObject
} else {
oo::class create ::GenericProfileActionData {
    superclass ::JObject
}
}

oo::define ::GenericProfileActionData {
    method initDefaults_GenericProfileActionData {} {
    }
    method initFields_GenericProfileActionData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData} ::GenericProfileActionData

namespace eval ::GenericProfileActionData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "GENERIC_CONFIGURATION_PROFILE_ACTION_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable SCRIPTValue {}
    variable SCRIPTSet 0
    proc staticGet_SCRIPT {} {
        variable SCRIPTValue
        variable SCRIPTSet
        if {!$SCRIPTSet} {
            set SCRIPTSet 1
            set SCRIPTValue "GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT"
        }
        return $SCRIPTValue
    }
    proc staticSet_SCRIPT {value} {
        variable SCRIPTValue
        variable SCRIPTSet
        set SCRIPTSet 1
        set SCRIPTValue $value
    }
}


