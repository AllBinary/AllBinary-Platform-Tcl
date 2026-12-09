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
# package org.allbinary.logic.util.cache

if {[info object isa class ::BasicArrayListCacheableInterfaceFactory]} {
    oo::define ::BasicArrayListCacheableInterfaceFactory superclass ::JObject
} else {
oo::class create ::BasicArrayListCacheableInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::BasicArrayListCacheableInterfaceFactory {
    method initDefaults_BasicArrayListCacheableInterfaceFactory {} {
    }
    method initFields_BasicArrayListCacheableInterfaceFactory {} {
        return
    }

    constructor {} {
        my initDefaults_BasicArrayListCacheableInterfaceFactory
        next
        my initFields_BasicArrayListCacheableInterfaceFactory
    }
    

    method getInstance {key} {
        return [::BasicArrayListCacheable new]
    }
}
jregisterclass {org.allbinary.logic.util.cache.BasicArrayListCacheableInterfaceFactory} ::BasicArrayListCacheableInterfaceFactory {::CacheableInterfaceFactoryInterface}

namespace eval ::BasicArrayListCacheableInterfaceFactory {
}


