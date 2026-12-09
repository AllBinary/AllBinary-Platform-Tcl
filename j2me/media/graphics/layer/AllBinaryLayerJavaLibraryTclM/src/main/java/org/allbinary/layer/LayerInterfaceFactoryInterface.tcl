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
# package org.allbinary.layer

if {[info object isa class ::LayerInterfaceFactoryInterface]} {
    oo::define ::LayerInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::LayerInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::LayerInterfaceFactoryInterface {
    method initDefaults_LayerInterfaceFactoryInterface {} {
    }
    method initFields_LayerInterfaceFactoryInterface {} {
        return
    }
    

    method getNextInstance {hashtable x y z} {
        ::error [jexception AbstractMethodError getNextInstance]
    }
}
jregisterclass {org.allbinary.layer.LayerInterfaceFactoryInterface} ::LayerInterfaceFactoryInterface

namespace eval ::LayerInterfaceFactoryInterface {
}


