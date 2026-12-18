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

if {[info object isa class ::UserEmailEventConfigurationMapping]} {
    oo::define ::UserEmailEventConfigurationMapping superclass ::JObject
} else {
oo::class create ::UserEmailEventConfigurationMapping {
    superclass ::JObject
}
}

oo::define ::UserEmailEventConfigurationMapping {
    method initDefaults_UserEmailEventConfigurationMapping {} {
        my variable userEmailEventConfigurationInterface
        set userEmailEventConfigurationInterface {}
    }
    method initFields_UserEmailEventConfigurationMapping {} {
        
        return
    }
    
    constructor {userEmailEventConfigurationInterface} {
        my initDefaults_UserEmailEventConfigurationMapping
        next
        my jset userEmailEventConfigurationInterface $userEmailEventConfigurationInterface
    }
    

    method toHashMap {} {
        my variable userEmailEventConfigurationInterface
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::UserEmailEventConfigurationData::staticGet_NAME] [$userEmailEventConfigurationInterface getName]
        $hashMap put [::UserEmailEventConfigurationData::staticGet_LISTENER_CLASSPATH] [$userEmailEventConfigurationInterface getEventListenerClassPath]
        return $hashMap
    }
    

    method getKey {} {
        return [::UserEmailEventConfigurationData::staticGet_NAME]
    }
    

    method toVector {} {
        my variable userEmailEventConfigurationInterface
        set vector [::BasicArrayListD new]
        $vector add [$userEmailEventConfigurationInterface getName]
        $vector add [$userEmailEventConfigurationInterface getEventListenerClassPath]
        return $vector
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationMapping} ::UserEmailEventConfigurationMapping {::TableMappingInterface}

namespace eval ::UserEmailEventConfigurationMapping {
}


