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

if {[info object isa class ::UserEmailEventConfigurationInterface]} {
    oo::define ::UserEmailEventConfigurationInterface superclass ::JObject
} else {
oo::class create ::UserEmailEventConfigurationInterface {
    superclass ::JObject
}
}

oo::define ::UserEmailEventConfigurationInterface {
    method initDefaults_UserEmailEventConfigurationInterface {} {
    }
    method initFields_UserEmailEventConfigurationInterface {} {
        return
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method setName {name} {
        ::error [jexception AbstractMethodError setName]
    }
    

    method getEventListenerClassPath {} {
        ::error [jexception AbstractMethodError getEventListenerClassPath]
    }
    

    method setEventListenerClassPath {eventListenerClassPath} {
        ::error [jexception AbstractMethodError setEventListenerClassPath]
    }
    

    method log {} {
        ::error [jexception AbstractMethodError log]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationInterface} ::UserEmailEventConfigurationInterface

namespace eval ::UserEmailEventConfigurationInterface {
}


