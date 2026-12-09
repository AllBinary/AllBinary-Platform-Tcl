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

if {[info object isa class ::AllBinaryLayerFactoryInterface]} {
    oo::define ::AllBinaryLayerFactoryInterface superclass ::JObject
} else {
oo::class create ::AllBinaryLayerFactoryInterface {
    superclass ::JObject
}
}

oo::define ::AllBinaryLayerFactoryInterface {
    method initDefaults_AllBinaryLayerFactoryInterface {} {
    }
    method initFields_AllBinaryLayerFactoryInterface {} {
        return
    }
    

    method getInstance {} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.layer.AllBinaryLayerFactoryInterface} ::AllBinaryLayerFactoryInterface

namespace eval ::AllBinaryLayerFactoryInterface {
}


