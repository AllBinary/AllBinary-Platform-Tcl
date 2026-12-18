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
# package org.allbinary.business.user.modules.admin.configuration

if {[info object isa class ::AdminConfigurationData]} {
    oo::define ::AdminConfigurationData superclass ::JObject
} else {
oo::class create ::AdminConfigurationData {
    superclass ::JObject
}
}

oo::define ::AdminConfigurationData {
    method initDefaults_AdminConfigurationData {} {
    }
    method initFields_AdminConfigurationData {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.modules.admin.configuration.AdminConfigurationData} ::AdminConfigurationData

namespace eval ::AdminConfigurationData {
    variable CONTEXTNAMEValue {}
    variable CONTEXTNAMESet 0
    proc staticGet_CONTEXTNAME {} {
        variable CONTEXTNAMEValue
        variable CONTEXTNAMESet
        if {!$CONTEXTNAMESet} {
            set CONTEXTNAMESet 1
            set CONTEXTNAMEValue "Admin"
        }
        return $CONTEXTNAMEValue
    }
    proc staticSet_CONTEXTNAME {value} {
        variable CONTEXTNAMEValue
        variable CONTEXTNAMESet
        set CONTEXTNAMESet 1
        set CONTEXTNAMEValue $value
    }
}


