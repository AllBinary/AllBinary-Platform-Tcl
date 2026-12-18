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
# package org.allbinary.graphics.color

if {[info object isa class ::ColorCacheableFactory]} {
    oo::define ::ColorCacheableFactory superclass ::JObject
} else {
oo::class create ::ColorCacheableFactory {
    superclass ::JObject
}
}

oo::define ::ColorCacheableFactory {
    method initDefaults_ColorCacheableFactory {} {
    }
    method initFields_ColorCacheableFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method getInstance {key} {
        return [::ColorCacheable new $key]
    }
}
jregisterclass {org.allbinary.graphics.color.ColorCacheableFactory} ::ColorCacheableFactory {::CacheableInterfaceFactoryInterface}

namespace eval ::ColorCacheableFactory {
}


