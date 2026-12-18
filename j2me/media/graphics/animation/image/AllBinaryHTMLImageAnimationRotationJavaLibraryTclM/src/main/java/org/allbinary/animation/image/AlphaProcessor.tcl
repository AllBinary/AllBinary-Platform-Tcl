# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.animation.image
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AlphaBaseProcessor}

if {[info object isa class ::AlphaProcessor]} {
    oo::define ::AlphaProcessor superclass ::AlphaBaseProcessor
} else {
oo::class create ::AlphaProcessor {
    superclass ::AlphaBaseProcessor
}
}

oo::define ::AlphaProcessor {
    method initDefaults_AlphaProcessor {} {
    }
    method initFields_AlphaProcessor {} {
        return
    }

    constructor {} {
        next
    }
    
    
    method setAlpha {args} {
        if {[llength $args] == 4} {
            lassign $args imageModifierUtil originalImage imageToShow alpha
        $imageModifierUtil setAlpha3 $imageToShow $alpha
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.animation.image.AlphaProcessor} ::AlphaProcessor

namespace eval ::AlphaProcessor {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::AlphaProcessor new]
        }
        return $instanceCValue
    }
    proc staticSet_instanceC {value} {
        variable instanceCValue
        variable instanceCSet
        set instanceCSet 1
        set instanceCValue $value
    }
    proc getInstance {} {
        return [::AlphaProcessor::staticGet_instanceC]
    }
}


