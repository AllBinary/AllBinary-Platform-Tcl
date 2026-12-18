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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MathVector}

if {[info object isa class ::XAxisMathVector]} {
    oo::define ::XAxisMathVector superclass ::MathVector
} else {
oo::class create ::XAxisMathVector {
    superclass ::MathVector
}
}

oo::define ::XAxisMathVector {
    method initDefaults_XAxisMathVector {} {
    }
    method initFields_XAxisMathVector {} {
        return
    }
    
    constructor {magnitudeBasicDecimal direction} {
        next $magnitudeBasicDecimal $direction
        my calculate
    }
    

    method calculate {} {
        set result [::YAxisMathVectorUtil::calculate [[my getMagnitude] getUnscaled] [my getDirection]]
        my jset resultBasicDecimal [::BasicDecimal new $result]
    }
}
jregisterclass {org.allbinary.logic.math.vector.XAxisMathVector} ::XAxisMathVector

namespace eval ::XAxisMathVector {
}


