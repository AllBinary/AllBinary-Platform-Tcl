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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ModifierBaseProcessor}

if {[info object isa class ::SetColorProcessor]} {
    oo::define ::SetColorProcessor superclass ::ModifierBaseProcessor
} else {
oo::class create ::SetColorProcessor {
    superclass ::ModifierBaseProcessor
}
}

oo::define ::SetColorProcessor {
    method initDefaults_SetColorProcessor {} {
    }
    method initFields_SetColorProcessor {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method updateColor {imageModifierUtil originalImage imageToShow index basicColor} {
        $imageModifierUtil setColor $originalImage $imageToShow $index $basicColor
    }
}
jregisterclass {org.allbinary.animation.image.SetColorProcessor} ::SetColorProcessor

namespace eval ::SetColorProcessor {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::SetColorProcessor new]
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
        return [::SetColorProcessor::staticGet_instanceC]
    }
}


