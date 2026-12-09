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
# package org.allbinary.direction

if {[info object isa class ::DirectionCompositeInterface]} {
    oo::define ::DirectionCompositeInterface superclass ::JObject
} else {
oo::class create ::DirectionCompositeInterface {
    superclass ::JObject
}
}

oo::define ::DirectionCompositeInterface {
    method initDefaults_DirectionCompositeInterface {} {
    }
    method initFields_DirectionCompositeInterface {} {
        return
    }
    

    method getDirection {} {
        ::error [jexception AbstractMethodError getDirection]
    }
}
jregisterclass {org.allbinary.direction.DirectionCompositeInterface} ::DirectionCompositeInterface

namespace eval ::DirectionCompositeInterface {
}


