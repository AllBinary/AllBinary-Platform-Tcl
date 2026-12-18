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

if {[info object isa class ::ChangeColorProcessor]} {
    oo::define ::ChangeColorProcessor superclass ::ModifierBaseProcessor
} else {
oo::class create ::ChangeColorProcessor {
    superclass ::ModifierBaseProcessor
}
}

oo::define ::ChangeColorProcessor {
    method initDefaults_ChangeColorProcessor {} {
    }
    method initFields_ChangeColorProcessor {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method updateColor {imageModifierUtil originalImage imageToShow index basicColor} {
        $imageModifierUtil changeColor $originalImage $imageToShow $index $basicColor
    }
}
jregisterclass {org.allbinary.animation.image.ChangeColorProcessor} ::ChangeColorProcessor

namespace eval ::ChangeColorProcessor {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::ChangeColorProcessor new]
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
        return [::ChangeColorProcessor::staticGet_instanceC]
    }
}


