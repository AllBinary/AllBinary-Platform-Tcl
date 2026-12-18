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

if {[info object isa class ::UserEmailEventListenerFactory]} {
    oo::define ::UserEmailEventListenerFactory superclass ::JObject
} else {
oo::class create ::UserEmailEventListenerFactory {
    superclass ::JObject
}
}

oo::define ::UserEmailEventListenerFactory {
    method initDefaults_UserEmailEventListenerFactory {} {
    }
    method initFields_UserEmailEventListenerFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventListenerFactory} ::UserEmailEventListenerFactory

namespace eval ::UserEmailEventListenerFactory {
    proc getInstance {abeClientInformation userEmailEventConfigurationInterface userInterface} {
        set params [jarray 1 {} {ClassOrInterfaceType}]
        set classes [jarray 1 {} {ClassOrInterfaceType}]
        $classes set 0 {::UserInterface}
        $params set 0 $userInterface
        return [[::AbeFactory::getInstance] getInstance $abeClientInformation [$userEmailEventConfigurationInterface getEventListenerClassPath] $classes $params]
    }
}


