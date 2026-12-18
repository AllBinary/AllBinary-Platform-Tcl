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
# package org.allbinary.game.ag.layer.weapon.mine

if {[info object isa class ::MineLayerFactory]} {
    oo::define ::MineLayerFactory superclass ::JObject
} else {
oo::class create ::MineLayerFactory {
    superclass ::JObject
}
}

oo::define ::MineLayerFactory {
    method initDefaults_MineLayerFactory {} {
        my variable viewPositionFactoryInterface
        set viewPositionFactoryInterface {}
    }
    method initFields_MineLayerFactory {} {
        
        return
    }
    
    constructor {viewPositionFactoryInterface} {
        my initDefaults_MineLayerFactory
        next
        my jset viewPositionFactoryInterface $viewPositionFactoryInterface
    }
    

    method getInstance {} {
        return [::MineLayer new [[my jget viewPositionFactoryInterface] getInstance]]
    }
}
jregisterclass {org.allbinary.game.ag.layer.weapon.mine.MineLayerFactory} ::MineLayerFactory {::AllBinaryLayerFactoryInterface}

namespace eval ::MineLayerFactory {
}


