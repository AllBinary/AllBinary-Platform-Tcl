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
# package org.allbinary.game.layer

if {[info object isa class ::LayerPlacementType]} {
    oo::define ::LayerPlacementType superclass ::JObject
} else {
oo::class create ::LayerPlacementType {
    superclass ::JObject
}
}

oo::define ::LayerPlacementType {
    method initDefaults_LayerPlacementType {} {
        my jset type 0
    }
    method initFields_LayerPlacementType {} {
        
        return
    }
    
    constructor {type} {
        my initDefaults_LayerPlacementType
        next
        my initFields_LayerPlacementType
        my jset type $type
    }
    

    method getType {} {
        return [my jget type]
    }
    

    method setType {type} {
        my jset type $type
    }
}
jregisterclass {org.allbinary.game.layer.LayerPlacementType} ::LayerPlacementType

namespace eval ::LayerPlacementType {
}


