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
# package org.allbinary.logic.math.vector

if {[info object isa class ::MathVectorInterface]} {
    oo::define ::MathVectorInterface superclass ::JObject
} else {
oo::class create ::MathVectorInterface {
    superclass ::JObject
}
}

oo::define ::MathVectorInterface {
    method initDefaults_MathVectorInterface {} {
    }
    method initFields_MathVectorInterface {} {
        return
    }
    

    method getDirection {} {
        ::error [jexception AbstractMethodError getDirection]
    }
    

    method getMagnitude {} {
        ::error [jexception AbstractMethodError getMagnitude]
    }
    

    method getResult {} {
        ::error [jexception AbstractMethodError getResult]
    }
}
jregisterclass {org.allbinary.logic.math.vector.MathVectorInterface} ::MathVectorInterface

namespace eval ::MathVectorInterface {
}


