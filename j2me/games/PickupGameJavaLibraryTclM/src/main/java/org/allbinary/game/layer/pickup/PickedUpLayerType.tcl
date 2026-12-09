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
# package org.allbinary.game.layer.pickup

if {[info object isa class ::PickedUpLayerType]} {
    oo::define ::PickedUpLayerType superclass ::JObject
} else {
oo::class create ::PickedUpLayerType {
    superclass ::JObject
}
}

oo::define ::PickedUpLayerType {
    method initDefaults_PickedUpLayerType {} {
        my jset name {}
    }
    method initFields_PickedUpLayerType {} {
        
        return
    }
    
    constructor {name} {
        my initDefaults_PickedUpLayerType
        next
        my initFields_PickedUpLayerType
        my jset name $name
    }
    

    method toString {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.game.layer.pickup.PickedUpLayerType} ::PickedUpLayerType

namespace eval ::PickedUpLayerType {
}


