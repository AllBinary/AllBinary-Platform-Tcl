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

if {[info object isa class ::LayerPlacementInterfaceBasicArrayListFactoryInterface]} {
    oo::define ::LayerPlacementInterfaceBasicArrayListFactoryInterface superclass ::JObject
} else {
oo::class create ::LayerPlacementInterfaceBasicArrayListFactoryInterface {
    superclass ::JObject
}
}

oo::define ::LayerPlacementInterfaceBasicArrayListFactoryInterface {
    method initDefaults_LayerPlacementInterfaceBasicArrayListFactoryInterface {} {
    }
    method initFields_LayerPlacementInterfaceBasicArrayListFactoryInterface {} {
        return
    }
    

    method getInstance {} {
        ::error [jexception AbstractMethodError getInstance]
    }
    

    method getOnDemandResources {} {
        ::error [jexception AbstractMethodError getOnDemandResources]
    }
}
jregisterclass {org.allbinary.game.layer.LayerPlacementInterfaceBasicArrayListFactoryInterface} ::LayerPlacementInterfaceBasicArrayListFactoryInterface

namespace eval ::LayerPlacementInterfaceBasicArrayListFactoryInterface {
}


