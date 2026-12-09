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
# package org.allbinary.image

if {[info object isa class ::GameFeatureImageCacheFactory]} {
    oo::define ::GameFeatureImageCacheFactory superclass ::JObject
} else {
oo::class create ::GameFeatureImageCacheFactory {
    superclass ::JObject
}
}

oo::define ::GameFeatureImageCacheFactory {
    method initDefaults_GameFeatureImageCacheFactory {} {
    }
    method initFields_GameFeatureImageCacheFactory {} {
        return
    }

    constructor {} {
        my initDefaults_GameFeatureImageCacheFactory
        next
        my initFields_GameFeatureImageCacheFactory
    }
    
    
    
}
jregisterclass {org.allbinary.image.GameFeatureImageCacheFactory} ::GameFeatureImageCacheFactory

namespace eval ::GameFeatureImageCacheFactory {
    proc getInstance {} {
        return [::ImageCacheFactory::getInstance]
    }
    proc init {} {
        ::ImageCacheFactory::init
    }
    proc releaseAll {} {
        [::ImageCacheFactory::getInstance] releaseAll
    }
}


