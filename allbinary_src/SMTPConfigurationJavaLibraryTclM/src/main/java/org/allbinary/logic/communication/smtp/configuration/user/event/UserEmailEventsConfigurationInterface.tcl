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

if {[info object isa class ::UserEmailEventsConfigurationInterface]} {
    oo::define ::UserEmailEventsConfigurationInterface superclass ::JObject
} else {
oo::class create ::UserEmailEventsConfigurationInterface {
    superclass ::JObject
}
}

oo::define ::UserEmailEventsConfigurationInterface {
    method initDefaults_UserEmailEventsConfigurationInterface {} {
    }
    method initFields_UserEmailEventsConfigurationInterface {} {
        return
    }
    

    method getEventConfigurationHashMap {} {
        ::error [jexception AbstractMethodError getEventConfigurationHashMap]
    }
    

    method addUserEmailEventConfiguration {userEmailEventConfigurationInterface} {
        ::error [jexception AbstractMethodError addUserEmailEventConfiguration]
    }
    

    method getEventListener {abeClientInformation userEmailEventNameData userInterface} {
        ::error [jexception AbstractMethodError getEventListener]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface} ::UserEmailEventsConfigurationInterface

namespace eval ::UserEmailEventsConfigurationInterface {
}


