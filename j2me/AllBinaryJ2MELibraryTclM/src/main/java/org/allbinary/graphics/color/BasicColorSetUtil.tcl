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
# package org.allbinary.graphics.color

if {[info object isa class ::BasicColorSetUtil]} {
    oo::define ::BasicColorSetUtil superclass ::JObject
} else {
oo::class create ::BasicColorSetUtil {
    superclass ::JObject
}
}

oo::define ::BasicColorSetUtil {
    method initDefaults_BasicColorSetUtil {} {
    }
    method initFields_BasicColorSetUtil {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_BasicColorSetUtil
        next
        my initFields_BasicColorSetUtil
    }
    

    method setBasicColorP {graphics basicColor} {
        $graphics setColor [junbox $basicColor intValue]
    }
    

    method setBasicColorP3 {graphics basicColor value} {
        $graphics setColor $value
    }
}
jregisterclass {org.allbinary.graphics.color.BasicColorSetUtil} ::BasicColorSetUtil

namespace eval ::BasicColorSetUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BasicColorSetUtil new]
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
        return [::BasicColorSetUtil::staticGet_instance]
    }
}


