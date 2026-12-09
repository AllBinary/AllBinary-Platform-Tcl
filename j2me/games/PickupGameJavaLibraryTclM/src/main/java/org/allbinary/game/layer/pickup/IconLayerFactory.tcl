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

if {[info object isa class ::IconLayerFactory]} {
    oo::define ::IconLayerFactory superclass ::JObject
} else {
oo::class create ::IconLayerFactory {
    superclass ::JObject
}
}

oo::define ::IconLayerFactory {
    method initDefaults_IconLayerFactory {} {
    }
    method initFields_IconLayerFactory {} {
        return
    }

    constructor {} {
        my initDefaults_IconLayerFactory
        next
        my initFields_IconLayerFactory
    }
    
}
jregisterclass {org.allbinary.game.layer.pickup.IconLayerFactory} ::IconLayerFactory

namespace eval ::IconLayerFactory {
    proc getInstance {animationInterface width height} {
        return [::IconLayer new $animationInterface $width $height]
    }
}


