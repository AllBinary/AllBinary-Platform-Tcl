# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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

if {[info object isa class ::AutomaticCacheInterfaceFactory]} {
    oo::define ::AutomaticCacheInterfaceFactory superclass ::JObject
} else {
oo::class create ::AutomaticCacheInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::AutomaticCacheInterfaceFactory {
    method initDefaults_AutomaticCacheInterfaceFactory {} {
    }
    method initFields_AutomaticCacheInterfaceFactory {} {
        return
    }
    
    constructor {} {
        my initDefaults_AutomaticCacheInterfaceFactory
        next
        my initFields_AutomaticCacheInterfaceFactory
    }
    
}
jregisterclass {org.allbinary.logic.util.cache.AutomaticCacheInterfaceFactory} ::AutomaticCacheInterfaceFactory

namespace eval ::AutomaticCacheInterfaceFactory {
    proc getInstance {cacheableInterfaceFactoryInterface cacheType cachePolicy} {
        ::error [jexception Exception [string cat "No such " [jstr $cacheType]]]
    }
}


