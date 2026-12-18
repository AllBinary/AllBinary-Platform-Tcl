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
# package org.allbinary.logic.math

if {[info object isa class ::MathData]} {
    oo::define ::MathData superclass ::JObject
} else {
oo::class create ::MathData {
    superclass ::JObject
}
}

oo::define ::MathData {
    method initDefaults_MathData {} {
        my variable EQUALS PLUS GREATER_THAN MINUS DIVIDE MULTIPLY
        set EQUALS {}
        set PLUS {}
        set GREATER_THAN {}
        set MINUS {}
        set DIVIDE {}
        set MULTIPLY {}
    }
    method initFields_MathData {} {
        
        my jset PLUS "+"
        my jset GREATER_THAN ">"
        
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_MathData
        next
        my initFields_MathData
        set commonSeps [::CommonSeps::getInstance]
        my jset EQUALS [$commonSeps jget EQUALS]
        my jset MINUS [$commonSeps jget DASH]
        my jset DIVIDE [$commonSeps jget FORWARD_SLASH]
        my jset MULTIPLY [[::CommonPhoneStrings::getInstance] jget STAR]
    }
}
jregisterclass {org.allbinary.logic.math.MathData} ::MathData

namespace eval ::MathData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::MathData new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::MathData::staticGet_instance]
    }
}


