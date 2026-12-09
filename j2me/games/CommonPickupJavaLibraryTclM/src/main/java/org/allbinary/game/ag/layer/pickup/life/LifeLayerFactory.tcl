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
# package org.allbinary.game.ag.layer.pickup.life

if {[info object isa class ::LifeLayerFactory]} {
    oo::define ::LifeLayerFactory superclass ::JObject
} else {
oo::class create ::LifeLayerFactory {
    superclass ::JObject
}
}

oo::define ::LifeLayerFactory {
    method initDefaults_LifeLayerFactory {} {
    }
    method initFields_LifeLayerFactory {} {
        return
    }

    constructor {} {
        my initDefaults_LifeLayerFactory
        next
        my initFields_LifeLayerFactory
    }
    

    method getInstance {} {
        return [::LifeLayer new]
    }
}
jregisterclass {org.allbinary.game.ag.layer.pickup.life.LifeLayerFactory} ::LifeLayerFactory {::AllBinaryLayerFactoryInterface}

namespace eval ::LifeLayerFactory {
}


