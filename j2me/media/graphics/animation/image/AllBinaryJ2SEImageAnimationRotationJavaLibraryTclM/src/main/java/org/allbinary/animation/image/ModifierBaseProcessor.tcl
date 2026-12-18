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

if {[info object isa class ::ModifierBaseProcessor]} {
    oo::define ::ModifierBaseProcessor superclass ::JObject
} else {
oo::class create ::ModifierBaseProcessor {
    superclass ::JObject
}
}

oo::define ::ModifierBaseProcessor {
    method initDefaults_ModifierBaseProcessor {} {
    }
    method initFields_ModifierBaseProcessor {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method updateColor {imageModifierUtil originalImage imageToShow index basicColor} {
    }
    

    method updateAlpha {imageModifierUtil originalImage imageToShow index alpha} {
    }
}
jregisterclass {org.allbinary.animation.image.ModifierBaseProcessor} ::ModifierBaseProcessor

namespace eval ::ModifierBaseProcessor {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ModifierBaseProcessor new]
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
        return [::ModifierBaseProcessor::staticGet_instance]
    }
}


