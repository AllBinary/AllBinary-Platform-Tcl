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
# package org.allbinary.animation.image

if {[info object isa class ::ImageArrayRotationAnimationCacheableInterfaceFactory]} {
    oo::define ::ImageArrayRotationAnimationCacheableInterfaceFactory superclass ::JObject
} else {
oo::class create ::ImageArrayRotationAnimationCacheableInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::ImageArrayRotationAnimationCacheableInterfaceFactory {
    method initDefaults_ImageArrayRotationAnimationCacheableInterfaceFactory {} {
    }
    method initFields_ImageArrayRotationAnimationCacheableInterfaceFactory {} {
        return
    }

    constructor {} {
        my initDefaults_ImageArrayRotationAnimationCacheableInterfaceFactory
        next
        my initFields_ImageArrayRotationAnimationCacheableInterfaceFactory
    }
    

    method getInstance {key} {
        return [::ImageArrayRotationAnimationCacheable new $key [::AnimationBehavior::getInstance]]
    }
}
jregisterclass {org.allbinary.animation.image.ImageArrayRotationAnimationCacheableInterfaceFactory} ::ImageArrayRotationAnimationCacheableInterfaceFactory {::CacheableInterfaceFactoryInterface}

namespace eval ::ImageArrayRotationAnimationCacheableInterfaceFactory {
}


