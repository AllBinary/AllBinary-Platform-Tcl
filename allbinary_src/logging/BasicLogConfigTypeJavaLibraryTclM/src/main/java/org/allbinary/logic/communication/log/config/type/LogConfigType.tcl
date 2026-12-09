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
        my jset name {}
        my jset description {}
    }
    method initFields_LogConfigType {} {
        
        
        return
    }
    
    constructor {name description} {
        my initDefaults_LogConfigType
        next
        my initFields_LogConfigType
        my jset name $name
        my jset description $description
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
}


