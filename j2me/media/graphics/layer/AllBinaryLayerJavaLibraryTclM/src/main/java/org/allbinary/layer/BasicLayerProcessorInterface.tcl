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

if {[info object isa class ::BasicLayerProcessorInterface]} {
    oo::define ::BasicLayerProcessorInterface superclass ::JObject
} else {
oo::class create ::BasicLayerProcessorInterface {
    superclass ::JObject
}
}

oo::define ::BasicLayerProcessorInterface {
    method initDefaults_BasicLayerProcessorInterface {} {
    }
    method initFields_BasicLayerProcessorInterface {} {
        return
    }
    

    method process {allBinaryLayerManager} {
        ::error [jexception AbstractMethodError process]
    }
}
jregisterclass {org.allbinary.layer.BasicLayerProcessorInterface} ::BasicLayerProcessorInterface

namespace eval ::BasicLayerProcessorInterface {
}


