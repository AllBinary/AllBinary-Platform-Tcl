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
# package org.allbinary.logic.communication.log.config.type

if {[info object isa class ::LogConfigType]} {
    oo::define ::LogConfigType superclass ::JObject
} else {
oo::class create ::LogConfigType {
    superclass ::JObject
}
}

oo::define ::LogConfigType {
    method initDefaults_LogConfigType {} {
        my variable logUtil name description
        set logUtil {}
        set name {}
        set description {}
    }
    method initFields_LogConfigType {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {name description} {
        my initDefaults_LogConfigType
        next
        my initFields_LogConfigType
        my jset name $name
        my jset description $description
        [::LogConfigType::staticGet_availableLogConfigTypes] add [self]
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getDescription {} {
        return [my jget description]
    }
    

    method setName {value} {
        my jset name $value
    }
    

    method setDescription {value} {
        my jset description $value
    }
}
jregisterclass {org.allbinary.logic.communication.log.config.type.LogConfigType} ::LogConfigType

namespace eval ::LogConfigType {
    variable availableLogConfigTypesValue {}
    variable availableLogConfigTypesSet 0
    proc staticGet_availableLogConfigTypes {} {
        variable availableLogConfigTypesValue
        variable availableLogConfigTypesSet
        if {!$availableLogConfigTypesSet} {
            set availableLogConfigTypesSet 1
            set availableLogConfigTypesValue [::BasicArrayListD new]
        }
        return $availableLogConfigTypesValue
    }
    proc staticSet_availableLogConfigTypes {value} {
        variable availableLogConfigTypesValue
        variable availableLogConfigTypesSet
        set availableLogConfigTypesSet 1
        set availableLogConfigTypesValue $value
    }
}


