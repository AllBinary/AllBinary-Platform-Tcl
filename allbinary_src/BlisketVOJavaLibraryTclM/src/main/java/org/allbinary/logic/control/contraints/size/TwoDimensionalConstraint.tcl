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

if {[info object isa class ::TwoDimensionalConstraint]} {
    oo::define ::TwoDimensionalConstraint superclass ::JObject
} else {
oo::class create ::TwoDimensionalConstraint {
    superclass ::JObject
}
}

oo::define ::TwoDimensionalConstraint {
    method initDefaults_TwoDimensionalConstraint {} {
        my variable widthSizeConstraintInterface heightSizeConstraintInterface
        set widthSizeConstraintInterface {}
        set heightSizeConstraintInterface {}
    }
    method initFields_TwoDimensionalConstraint {} {
        
        
        return
    }
    
    constructor {node} {
        my initDefaults_TwoDimensionalConstraint
        next
    }
    

    method getHeight {} {
        return [my jget heightSizeConstraintInterface]
    }
    

    method getWidth {} {
        return [my jget widthSizeConstraintInterface]
    }
    

    method setHeight {heightSizeConstraintInterface} {
        my jset heightSizeConstraintInterface $heightSizeConstraintInterface
    }
    

    method setWidth {widthSizeConstraintInterface} {
        my jset widthSizeConstraintInterface $widthSizeConstraintInterface
    }
}
jregisterclass {org.allbinary.logic.control.contraints.size.TwoDimensionalConstraint} ::TwoDimensionalConstraint {::TwoDimensionalConstraintInterface}

namespace eval ::TwoDimensionalConstraint {
}


