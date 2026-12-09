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
# package org.allbinary.game.part

if {[info object isa class ::PartFactoryInterface]} {
    oo::define ::PartFactoryInterface superclass ::JObject
} else {
oo::class create ::PartFactoryInterface {
    superclass ::JObject
}
}

oo::define ::PartFactoryInterface {
    method initDefaults_PartFactoryInterface {} {
    }
    method initFields_PartFactoryInterface {} {
        return
    }
    

    method getInstance {sourceLayerInterface relativeRelationship} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.game.part.PartFactoryInterface} ::PartFactoryInterface

namespace eval ::PartFactoryInterface {
}


