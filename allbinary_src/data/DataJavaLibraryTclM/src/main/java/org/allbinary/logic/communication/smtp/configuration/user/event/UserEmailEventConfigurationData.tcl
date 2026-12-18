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
# package org.allbinary.logic.communication.smtp.configuration.user.event

if {[info object isa class ::UserEmailEventConfigurationData]} {
    oo::define ::UserEmailEventConfigurationData superclass ::JObject
} else {
oo::class create ::UserEmailEventConfigurationData {
    superclass ::JObject
}
}

oo::define ::UserEmailEventConfigurationData {
    method initDefaults_UserEmailEventConfigurationData {} {
    }
    method initFields_UserEmailEventConfigurationData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData} ::UserEmailEventConfigurationData

namespace eval ::UserEmailEventConfigurationData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "EMAIL_EVENT_CONFIGURATION_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable LISTENER_CLASSPATHValue {}
    variable LISTENER_CLASSPATHSet 0
    proc staticGet_LISTENER_CLASSPATH {} {
        variable LISTENER_CLASSPATHValue
        variable LISTENER_CLASSPATHSet
        if {!$LISTENER_CLASSPATHSet} {
            set LISTENER_CLASSPATHSet 1
            set LISTENER_CLASSPATHValue "EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH"
        }
        return $LISTENER_CLASSPATHValue
    }
    proc staticSet_LISTENER_CLASSPATH {value} {
        variable LISTENER_CLASSPATHValue
        variable LISTENER_CLASSPATHSet
        set LISTENER_CLASSPATHSet 1
        set LISTENER_CLASSPATHValue $value
    }
}


