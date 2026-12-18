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

if {[info object isa class ::UserEmailEventsConfigurationData]} {
    oo::define ::UserEmailEventsConfigurationData superclass ::JObject
} else {
oo::class create ::UserEmailEventsConfigurationData {
    superclass ::JObject
}
}

oo::define ::UserEmailEventsConfigurationData {
    method initDefaults_UserEmailEventsConfigurationData {} {
    }
    method initFields_UserEmailEventsConfigurationData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationData} ::UserEmailEventsConfigurationData

namespace eval ::UserEmailEventsConfigurationData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "EMAIL_EVENTS_CONFIGURATION_NAME"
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


