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

if {[info object isa class ::CostLayerInterfaceFactoryInterface]} {
    oo::define ::CostLayerInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::CostLayerInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::CostLayerInterfaceFactoryInterface {
    method initDefaults_CostLayerInterfaceFactoryInterface {} {
    }
    method initFields_CostLayerInterfaceFactoryInterface {} {
        return
    }
    

    method getCost {} {
        ::error [jexception AbstractMethodError getCost]
    }
}
jregisterclass {org.allbinary.game.layer.CostLayerInterfaceFactoryInterface} ::CostLayerInterfaceFactoryInterface {::LayerInterfaceFactoryInterface}

namespace eval ::CostLayerInterfaceFactoryInterface {
}


