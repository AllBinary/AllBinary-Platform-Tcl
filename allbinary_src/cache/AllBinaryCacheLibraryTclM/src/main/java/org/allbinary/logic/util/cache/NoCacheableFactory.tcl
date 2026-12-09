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

if {[info object isa class ::NoCacheableFactory]} {
    oo::define ::NoCacheableFactory superclass ::JObject
} else {
oo::class create ::NoCacheableFactory {
    superclass ::JObject
}
}

oo::define ::NoCacheableFactory {
    method initDefaults_NoCacheableFactory {} {
    }
    method initFields_NoCacheableFactory {} {
        return
    }
    
    constructor {} {
        my initDefaults_NoCacheableFactory
        next
        my initFields_NoCacheableFactory
    }
    

    method getInstance {key} {
        ::error [jexception Exception "This Factory Does Not"]
    }
}
jregisterclass {org.allbinary.logic.util.cache.NoCacheableFactory} ::NoCacheableFactory {::CacheableInterfaceFactoryInterface}

namespace eval ::NoCacheableFactory {
}


