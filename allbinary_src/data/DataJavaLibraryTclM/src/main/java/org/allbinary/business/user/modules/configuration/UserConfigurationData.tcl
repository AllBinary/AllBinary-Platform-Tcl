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
# package org.allbinary.business.user.modules.configuration

if {[info object isa class ::UserConfigurationData]} {
    oo::define ::UserConfigurationData superclass ::JObject
} else {
oo::class create ::UserConfigurationData {
    superclass ::JObject
}
}

oo::define ::UserConfigurationData {
    method initDefaults_UserConfigurationData {} {
    }
    method initFields_UserConfigurationData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.business.user.modules.configuration.UserConfigurationData} ::UserConfigurationData

namespace eval ::UserConfigurationData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "USER_CONFIGURATION_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable UNCRYPTED_EXTENSIONValue {}
    variable UNCRYPTED_EXTENSIONSet 0
    proc staticGet_UNCRYPTED_EXTENSION {} {
        variable UNCRYPTED_EXTENSIONValue
        variable UNCRYPTED_EXTENSIONSet
        if {!$UNCRYPTED_EXTENSIONSet} {
            set UNCRYPTED_EXTENSIONSet 1
            set UNCRYPTED_EXTENSIONValue [[::CommonDataFileStrings::getInstance] jget UNCRYPTED_EXTENSION]
        }
        return $UNCRYPTED_EXTENSIONValue
    }
    proc staticSet_UNCRYPTED_EXTENSION {value} {
        variable UNCRYPTED_EXTENSIONValue
        variable UNCRYPTED_EXTENSIONSet
        set UNCRYPTED_EXTENSIONSet 1
        set UNCRYPTED_EXTENSIONValue $value
    }
    variable ENCRYPTED_EXTENSIONValue {}
    variable ENCRYPTED_EXTENSIONSet 0
    proc staticGet_ENCRYPTED_EXTENSION {} {
        variable ENCRYPTED_EXTENSIONValue
        variable ENCRYPTED_EXTENSIONSet
        if {!$ENCRYPTED_EXTENSIONSet} {
            set ENCRYPTED_EXTENSIONSet 1
            set ENCRYPTED_EXTENSIONValue [[::CommonDataFileStrings::getInstance] jget ENCRYPTED_EXTENSION]
        }
        return $ENCRYPTED_EXTENSIONValue
    }
    proc staticSet_ENCRYPTED_EXTENSION {value} {
        variable ENCRYPTED_EXTENSIONValue
        variable ENCRYPTED_EXTENSIONSet
        set ENCRYPTED_EXTENSIONSet 1
        set ENCRYPTED_EXTENSIONValue $value
    }
}


