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

if {[info object isa class ::UserEmailEventsConfigurationMapping]} {
    oo::define ::UserEmailEventsConfigurationMapping superclass ::JObject
} else {
oo::class create ::UserEmailEventsConfigurationMapping {
    superclass ::JObject
}
}

oo::define ::UserEmailEventsConfigurationMapping {
    method initDefaults_UserEmailEventsConfigurationMapping {} {
        my variable userEmailEventsConfigurationInterface
        set userEmailEventsConfigurationInterface {}
    }
    method initFields_UserEmailEventsConfigurationMapping {} {
        
        return
    }
    
    constructor {userEmailEventsConfigurationInterface} {
        my initDefaults_UserEmailEventsConfigurationMapping
        next
        my jset userEmailEventsConfigurationInterface $userEmailEventsConfigurationInterface
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        return $hashMap
    }
    

    method getKey {} {
        return [::UserEmailEventsConfigurationData::staticGet_NAME]
    }
    

    method toVector {} {
        set vector [::BasicArrayListD new]
        return $vector
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationMapping} ::UserEmailEventsConfigurationMapping {::TableMappingInterface}

namespace eval ::UserEmailEventsConfigurationMapping {
}


