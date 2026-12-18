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
# package org.allbinary.media.image.io

if {[info object isa class ::IIOImageCacheableFactory]} {
    oo::define ::IIOImageCacheableFactory superclass ::JObject
} else {
oo::class create ::IIOImageCacheableFactory {
    superclass ::JObject
}
}

oo::define ::IIOImageCacheableFactory {
    method initDefaults_IIOImageCacheableFactory {} {
    }
    method initFields_IIOImageCacheableFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method getInstance {key} {
        return [::IIOImageCacheable new $key]
    }
}
jregisterclass {org.allbinary.media.image.io.IIOImageCacheableFactory} ::IIOImageCacheableFactory {::CacheableInterfaceFactoryInterface}

namespace eval ::IIOImageCacheableFactory {
}


