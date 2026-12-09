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
# package org.allbinary.animation

if {[info object isa class ::AnimationBehavior]} {
    oo::define ::AnimationBehavior superclass ::JObject
} else {
oo::class create ::AnimationBehavior {
    superclass ::JObject
}
}

oo::define ::AnimationBehavior {
    method initDefaults_AnimationBehavior {} {
    }
    method initFields_AnimationBehavior {} {
        return
    }

    constructor {} {
        my initDefaults_AnimationBehavior
        next
        my initFields_AnimationBehavior
    }
    
    

    method reset {} {
    }
}
jregisterclass {org.allbinary.animation.AnimationBehavior} ::AnimationBehavior

namespace eval ::AnimationBehavior {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AnimationBehavior new]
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
        return [::AnimationBehavior::staticGet_instance]
    }
}


