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

if {[info object isa class ::ScaleBaseProcessor]} {
    oo::define ::ScaleBaseProcessor superclass ::JObject
} else {
oo::class create ::ScaleBaseProcessor {
    superclass ::JObject
}
}

oo::define ::ScaleBaseProcessor {
    method initDefaults_ScaleBaseProcessor {} {
    }
    method initFields_ScaleBaseProcessor {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method update {originalImage originalImageArray imageToShowArray index scaleX scaleY maxScaleX maxScaleY} {
    }
}
jregisterclass {org.allbinary.animation.image.ScaleBaseProcessor} ::ScaleBaseProcessor

namespace eval ::ScaleBaseProcessor {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ScaleBaseProcessor new]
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
        return [::ScaleBaseProcessor::staticGet_instance]
    }
}


