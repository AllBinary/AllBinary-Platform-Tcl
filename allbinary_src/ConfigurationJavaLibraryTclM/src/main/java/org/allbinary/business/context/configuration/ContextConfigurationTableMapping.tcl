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
# package org.allbinary.business.context.configuration

if {[info object isa class ::ContextConfigurationTableMapping]} {
    oo::define ::ContextConfigurationTableMapping superclass ::JObject
} else {
oo::class create ::ContextConfigurationTableMapping {
    superclass ::JObject
}
}

oo::define ::ContextConfigurationTableMapping {
    method initDefaults_ContextConfigurationTableMapping {} {
        my variable contextConfigurationInterface
        set contextConfigurationInterface {}
    }
    method initFields_ContextConfigurationTableMapping {} {
        
        return
    }
    
    constructor {contextConfigurationInterface} {
        my initDefaults_ContextConfigurationTableMapping
        next
        my jset contextConfigurationInterface $contextConfigurationInterface
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        return $hashMap
    }
    

    method getKey {} {
        return [[::ContextConfigurationData::getInstance] jget NAME]
    }
    

    method toVector {} {
        set vector [::BasicArrayListD new]
        return $vector
    }
}
jregisterclass {org.allbinary.business.context.configuration.ContextConfigurationTableMapping} ::ContextConfigurationTableMapping {::TableMappingInterface}

namespace eval ::ContextConfigurationTableMapping {
}


