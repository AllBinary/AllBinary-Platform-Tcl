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
# package org.allbinary.vector

if {[info object isa class ::VectorInterface]} {
    oo::define ::VectorInterface superclass ::JObject
} else {
oo::class create ::VectorInterface {
    superclass ::JObject
}
}

oo::define ::VectorInterface {
    method initDefaults_VectorInterface {} {
    }
    method initFields_VectorInterface {} {
        return
    }
    

    method getPoints {frame} {
        ::error [jexception AbstractMethodError getPoints]
    }
    

    method setPoints {currentPoints} {
        ::error [jexception AbstractMethodError setPoints]
    }
}
jregisterclass {org.allbinary.vector.VectorInterface} ::VectorInterface

namespace eval ::VectorInterface {
}


