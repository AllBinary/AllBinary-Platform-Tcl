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
# package org.allbinary.input.motion.button

if {[info object isa class ::TouchScreenType]} {
    oo::define ::TouchScreenType superclass ::JObject
} else {
oo::class create ::TouchScreenType {
    superclass ::JObject
}
}

oo::define ::TouchScreenType {
    method initDefaults_TouchScreenType {} {
        my jset name {}
    }
    method initFields_TouchScreenType {} {
        
        return
    }
    
    constructor {name} {
        my initDefaults_TouchScreenType
        next
        my initFields_TouchScreenType
        my jset name $name
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method toString {} {
        return [my getName]
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchScreenType} ::TouchScreenType

namespace eval ::TouchScreenType {
}


