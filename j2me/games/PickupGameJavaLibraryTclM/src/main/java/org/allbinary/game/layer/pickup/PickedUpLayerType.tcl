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
    method initFields_PickedUpLayerType {} {
        my jset name {}
        
        return
    }
    

    constructor {name} {
        next
        my initFields_PickedUpLayerType
        my jset name $name
    }
    

    method toString {} {
        return [my jget name]
    }
}

namespace eval ::PickedUpLayerType {
}


