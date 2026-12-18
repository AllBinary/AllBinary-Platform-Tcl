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

if {[info object isa class ::EmailServerConfigurationMapping]} {
    oo::define ::EmailServerConfigurationMapping superclass ::JObject
} else {
oo::class create ::EmailServerConfigurationMapping {
    superclass ::JObject
}
}

oo::define ::EmailServerConfigurationMapping {
    method initDefaults_EmailServerConfigurationMapping {} {
        my variable emailServerConfigurationInterface
        set emailServerConfigurationInterface {}
    }
    method initFields_EmailServerConfigurationMapping {} {
        
        return
    }
    
    constructor {emailServerConfigurationInterface} {
        my initDefaults_EmailServerConfigurationMapping
        next
        my jset emailServerConfigurationInterface $emailServerConfigurationInterface
    }
    

    method toHashMap {} {
        my variable emailServerConfigurationInterface
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::EmailServerConfigurationData::staticGet_SERVER] [$emailServerConfigurationInterface getSmtpServer]
        $hashMap put [::EmailServerConfigurationData::staticGet_ACCOUNT] [$emailServerConfigurationInterface getAccountName]
        $hashMap put [::EmailServerConfigurationData::staticGet_PASSWORD] [$emailServerConfigurationInterface getPassword]
        return $hashMap
    }
    

    method getKey {} {
        return [::EmailServerConfigurationData::staticGet_NAME]
    }
    

    method toVector {} {
        set vector [::BasicArrayListD new]
        $vector add [[my jget emailServerConfigurationInterface] getSmtpServer]
        return $vector
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationMapping} ::EmailServerConfigurationMapping {::TableMappingInterface}

namespace eval ::EmailServerConfigurationMapping {
}


