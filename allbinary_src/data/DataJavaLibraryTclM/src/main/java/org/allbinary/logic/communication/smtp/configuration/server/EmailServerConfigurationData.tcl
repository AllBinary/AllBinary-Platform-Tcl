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
# package org.allbinary.logic.communication.smtp.configuration.server

if {[info object isa class ::EmailServerConfigurationData]} {
    oo::define ::EmailServerConfigurationData superclass ::JObject
} else {
oo::class create ::EmailServerConfigurationData {
    superclass ::JObject
}
}

oo::define ::EmailServerConfigurationData {
    method initDefaults_EmailServerConfigurationData {} {
    }
    method initFields_EmailServerConfigurationData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData} ::EmailServerConfigurationData

namespace eval ::EmailServerConfigurationData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "EMAIL_SERVER_CONFIGURATION_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable SERVERValue {}
    variable SERVERSet 0
    proc staticGet_SERVER {} {
        variable SERVERValue
        variable SERVERSet
        if {!$SERVERSet} {
            set SERVERSet 1
            set SERVERValue "EMAIL_SERVER_CONFIGURATION_SERVER"
        }
        return $SERVERValue
    }
    proc staticSet_SERVER {value} {
        variable SERVERValue
        variable SERVERSet
        set SERVERSet 1
        set SERVERValue $value
    }
    variable ACCOUNTValue {}
    variable ACCOUNTSet 0
    proc staticGet_ACCOUNT {} {
        variable ACCOUNTValue
        variable ACCOUNTSet
        if {!$ACCOUNTSet} {
            set ACCOUNTSet 1
            set ACCOUNTValue "EMAIL_SERVER_CONFIGURATION_ACCOUNT"
        }
        return $ACCOUNTValue
    }
    proc staticSet_ACCOUNT {value} {
        variable ACCOUNTValue
        variable ACCOUNTSet
        set ACCOUNTSet 1
        set ACCOUNTValue $value
    }
    variable PASSWORDValue {}
    variable PASSWORDSet 0
    proc staticGet_PASSWORD {} {
        variable PASSWORDValue
        variable PASSWORDSet
        if {!$PASSWORDSet} {
            set PASSWORDSet 1
            set PASSWORDValue "EMAIL_SERVER_CONFIGURATION_PASSWORD"
        }
        return $PASSWORDValue
    }
    proc staticSet_PASSWORD {value} {
        variable PASSWORDValue
        variable PASSWORDSet
        set PASSWORDSet 1
        set PASSWORDValue $value
    }
}


