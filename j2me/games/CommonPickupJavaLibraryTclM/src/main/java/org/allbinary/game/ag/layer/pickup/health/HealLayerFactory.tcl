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
# package org.allbinary.game.ag.layer.pickup.health

if {[info object isa class ::HealLayerFactory]} {
    oo::define ::HealLayerFactory superclass ::JObject
} else {
oo::class create ::HealLayerFactory {
    superclass ::JObject
}
}

oo::define ::HealLayerFactory {
    method initDefaults_HealLayerFactory {} {
    }
    method initFields_HealLayerFactory {} {
        return
    }

    constructor {} {
        my initDefaults_HealLayerFactory
        next
        my initFields_HealLayerFactory
    }
    

    method getInstance {} {
        return [::HealLayer new]
    }
}
jregisterclass {org.allbinary.game.ag.layer.pickup.health.HealLayerFactory} ::HealLayerFactory {::AllBinaryLayerFactoryInterface}

namespace eval ::HealLayerFactory {
}


