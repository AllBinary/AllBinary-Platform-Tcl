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

if {[info object isa class ::CacheInterfaceFactory]} {
    oo::define ::CacheInterfaceFactory superclass ::JObject
} else {
oo::class create ::CacheInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::CacheInterfaceFactory {
    method initDefaults_CacheInterfaceFactory {} {
    }
    method initFields_CacheInterfaceFactory {} {
        return
    }
    
    constructor {} {
        my initDefaults_CacheInterfaceFactory
        next
        my initFields_CacheInterfaceFactory
    }
    
}
jregisterclass {org.allbinary.logic.util.cache.CacheInterfaceFactory} ::CacheInterfaceFactory

namespace eval ::CacheInterfaceFactory {
    proc getInstance {cacheType cachePolicy} {
        ::error [jexception Exception [string cat "No such " [jstr $cacheType]]]
    }
}


