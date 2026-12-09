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
# package org.allbinary.animation

if {[info object isa class ::VectorAnimationFactory]} {
    oo::define ::VectorAnimationFactory superclass ::JObject
} else {
oo::class create ::VectorAnimationFactory {
    superclass ::JObject
}
}

oo::define ::VectorAnimationFactory {
    method initDefaults_VectorAnimationFactory {} {
    }
    method initFields_VectorAnimationFactory {} {
        return
    }

    constructor {} {
        my initDefaults_VectorAnimationFactory
        next
        my initFields_VectorAnimationFactory
    }
    

    method getInstance {points basicColor} {
        return [::VectorAnimation new $points $basicColor [::AnimationBehavior::getInstance]]
    }
}
jregisterclass {org.allbinary.animation.VectorAnimationFactory} ::VectorAnimationFactory {::VectorAnimationFactoryInterface}

namespace eval ::VectorAnimationFactory {
}


