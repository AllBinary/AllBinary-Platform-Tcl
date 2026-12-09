# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

if {[info object isa class ::DemoLockedWithCostLayerInterfaceFactoryInterface]} {
    oo::define ::DemoLockedWithCostLayerInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::DemoLockedWithCostLayerInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::DemoLockedWithCostLayerInterfaceFactoryInterface {
    method initDefaults_DemoLockedWithCostLayerInterfaceFactoryInterface {} {
    }
    method initFields_DemoLockedWithCostLayerInterfaceFactoryInterface {} {
        return
    }
    

    method isDemoLocked {} {
        ::error [jexception AbstractMethodError isDemoLocked]
    }
}
jregisterclass {org.allbinary.game.layer.DemoLockedWithCostLayerInterfaceFactoryInterface} ::DemoLockedWithCostLayerInterfaceFactoryInterface {::CostLayerInterfaceFactoryInterface}

namespace eval ::DemoLockedWithCostLayerInterfaceFactoryInterface {
}


