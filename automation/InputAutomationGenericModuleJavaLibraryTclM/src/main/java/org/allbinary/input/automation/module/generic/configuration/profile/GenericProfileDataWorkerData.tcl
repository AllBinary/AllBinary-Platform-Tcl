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
# package org.allbinary.input.automation.module.generic.configuration.profile

if {[info object isa class ::GenericProfileDataWorkerData]} {
    oo::define ::GenericProfileDataWorkerData superclass ::JObject
} else {
oo::class create ::GenericProfileDataWorkerData {
    superclass ::JObject
}
}

oo::define ::GenericProfileDataWorkerData {
    method initDefaults_GenericProfileDataWorkerData {} {
    }
    method initFields_GenericProfileDataWorkerData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerData} ::GenericProfileDataWorkerData

namespace eval ::GenericProfileDataWorkerData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "GENERIC_PROFILE_DATA_WORKER_NAME"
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


