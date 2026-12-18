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

if {[info object isa class ::AlphaBaseProcessor]} {
    oo::define ::AlphaBaseProcessor superclass ::JObject
} else {
oo::class create ::AlphaBaseProcessor {
    superclass ::JObject
}
}

oo::define ::AlphaBaseProcessor {
    method initDefaults_AlphaBaseProcessor {} {
    }
    method initFields_AlphaBaseProcessor {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method setAlpha {imageModifierUtil originalImage imageToShow alpha} {
    }
}
jregisterclass {org.allbinary.animation.image.AlphaBaseProcessor} ::AlphaBaseProcessor

namespace eval ::AlphaBaseProcessor {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AlphaBaseProcessor new]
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
        return [::AlphaBaseProcessor::staticGet_instance]
    }
}


