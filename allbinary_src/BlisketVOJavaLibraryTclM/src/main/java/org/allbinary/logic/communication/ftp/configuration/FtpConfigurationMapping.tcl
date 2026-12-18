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
# package org.allbinary.logic.communication.ftp.configuration

if {[info object isa class ::FtpConfigurationMapping]} {
    oo::define ::FtpConfigurationMapping superclass ::JObject
} else {
oo::class create ::FtpConfigurationMapping {
    superclass ::JObject
}
}

oo::define ::FtpConfigurationMapping {
    method initDefaults_FtpConfigurationMapping {} {
        my variable ftpConfigurationInterface
        set ftpConfigurationInterface {}
    }
    method initFields_FtpConfigurationMapping {} {
        
        return
    }
    
    constructor {ftpConfigurationInterface} {
        my initDefaults_FtpConfigurationMapping
        next
        my jset ftpConfigurationInterface $ftpConfigurationInterface
    }
    

    method toHashMap {} {
        my variable ftpConfigurationInterface
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::FtpConfigurationData::staticGet_SERVER] [$ftpConfigurationInterface getServer]
        $hashMap put [::FtpConfigurationData::staticGet_USERNAME] [$ftpConfigurationInterface getUserName]
        $hashMap put [::FtpConfigurationData::staticGet_PASSWORD] [$ftpConfigurationInterface getPassword]
        $hashMap put [::FtpConfigurationData::staticGet_PATH] [$ftpConfigurationInterface getPath]
        return $hashMap
    }
    

    method getKey {} {
        return [::FtpConfigurationData::staticGet_NAME]
    }
    

    method toVector {} {
        my variable ftpConfigurationInterface
        set vector [::BasicArrayListD new]
        $vector add [$ftpConfigurationInterface getServer]
        $vector add [$ftpConfigurationInterface getUserName]
        $vector add [$ftpConfigurationInterface getPassword]
        $vector add [$ftpConfigurationInterface getPath]
        return $vector
    }
}
jregisterclass {org.allbinary.logic.communication.ftp.configuration.FtpConfigurationMapping} ::FtpConfigurationMapping {::TableMappingInterface}

namespace eval ::FtpConfigurationMapping {
}


