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

if {[info object isa class ::GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory]} {
    oo::define ::GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory superclass ::JObject
} else {
oo::class create ::GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory {
    method initDefaults_GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory {} {
    }
    method initFields_GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory {} {
        return
    }
    

    method getInstance {level} {
        ::error [jexception AbstractMethodError getInstance]
    }
    

    method size {} {
        ::error [jexception AbstractMethodError size]
    }
}
jregisterclass {org.allbinary.game.layer.GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory} ::GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory

namespace eval ::GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory {
}


