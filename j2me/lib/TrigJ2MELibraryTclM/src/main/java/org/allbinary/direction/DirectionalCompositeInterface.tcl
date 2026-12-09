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

if {[info object isa class ::DirectionalCompositeInterface]} {
    oo::define ::DirectionalCompositeInterface superclass ::JObject
} else {
oo::class create ::DirectionalCompositeInterface {
    superclass ::JObject
}
}

oo::define ::DirectionalCompositeInterface {
    method initDefaults_DirectionalCompositeInterface {} {
    }
    method initFields_DirectionalCompositeInterface {} {
        return
    }
    

    method getDirectionalInterface {} {
        ::error [jexception AbstractMethodError getDirectionalInterface]
    }
}
jregisterclass {org.allbinary.direction.DirectionalCompositeInterface} ::DirectionalCompositeInterface

namespace eval ::DirectionalCompositeInterface {
}


