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
# package org.allbinary.logic.control.contraints.size

if {[info object isa class ::TwoDimensionalConstraintInterface]} {
    oo::define ::TwoDimensionalConstraintInterface superclass ::JObject
} else {
oo::class create ::TwoDimensionalConstraintInterface {
    superclass ::JObject
}
}

oo::define ::TwoDimensionalConstraintInterface {
    method initDefaults_TwoDimensionalConstraintInterface {} {
    }
    method initFields_TwoDimensionalConstraintInterface {} {
        return
    }
    

    method getHeight {} {
        ::error [jexception AbstractMethodError getHeight]
    }
    

    method getWidth {} {
        ::error [jexception AbstractMethodError getWidth]
    }
    

    method setHeight {heightSizeConstraintInterface} {
        ::error [jexception AbstractMethodError setHeight]
    }
    

    method setWidth {widthSizeConstraintInterface} {
        ::error [jexception AbstractMethodError setWidth]
    }
}
jregisterclass {org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface} ::TwoDimensionalConstraintInterface

namespace eval ::TwoDimensionalConstraintInterface {
}


