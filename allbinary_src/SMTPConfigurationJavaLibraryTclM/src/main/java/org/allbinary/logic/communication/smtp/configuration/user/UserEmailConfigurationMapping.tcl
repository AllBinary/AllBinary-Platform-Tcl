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
# package org.allbinary.logic.communication.smtp.configuration.user

if {[info object isa class ::UserEmailConfigurationMapping]} {
    oo::define ::UserEmailConfigurationMapping superclass ::JObject
} else {
oo::class create ::UserEmailConfigurationMapping {
    superclass ::JObject
}
}

oo::define ::UserEmailConfigurationMapping {
    method initDefaults_UserEmailConfigurationMapping {} {
        my variable userEmailConfigurationInterface
        set userEmailConfigurationInterface {}
    }
    method initFields_UserEmailConfigurationMapping {} {
        
        return
    }
    
    constructor {userEmailConfigurationInterface} {
        my initDefaults_UserEmailConfigurationMapping
        next
        my jset userEmailConfigurationInterface $userEmailConfigurationInterface
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        return $hashMap
    }
    

    method getKey {} {
        return [::UserEmailConfigurationData::staticGet_NAME]
    }
    

    method toVector {} {
        set vector [::BasicArrayListD new]
        return $vector
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationMapping} ::UserEmailConfigurationMapping {::TableMappingInterface}

namespace eval ::UserEmailConfigurationMapping {
}


