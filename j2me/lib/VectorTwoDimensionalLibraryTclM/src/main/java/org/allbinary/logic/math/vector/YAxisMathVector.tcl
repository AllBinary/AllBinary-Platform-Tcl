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

if {[info object isa class ::YAxisMathVector]} {
    oo::define ::YAxisMathVector superclass ::MathVector
} else {
oo::class create ::YAxisMathVector {
    superclass ::MathVector
}
}

oo::define ::YAxisMathVector {
    method initDefaults_YAxisMathVector {} {
    }
    method initFields_YAxisMathVector {} {
        return
    }
    
    constructor {magnitudeBasicDecimal direction} {
        next $magnitudeBasicDecimal $direction
        my calculate
    }
    

    method getResult {} {
        return [my jget resultBasicDecimal]
    }
    

    method calculate {} {
        set result [::YAxisMathVectorUtil::calculate [[my getMagnitude] getUnscaled] [my getDirection]]
        my jset resultBasicDecimal [::BasicDecimal new $result]
    }
}
jregisterclass {org.allbinary.logic.math.vector.YAxisMathVector} ::YAxisMathVector

namespace eval ::YAxisMathVector {
}


