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

if {[info object isa class ::AutomaticCacheInterface]} {
    oo::define ::AutomaticCacheInterface superclass ::JObject
} else {
oo::class create ::AutomaticCacheInterface {
    superclass ::JObject
}
}

oo::define ::AutomaticCacheInterface {
    method initDefaults_AutomaticCacheInterface {} {
    }
    method initFields_AutomaticCacheInterface {} {
        return
    }
    

    method get {key} {
        ::error [jexception AbstractMethodError get]
    }
}
jregisterclass {org.allbinary.logic.util.cache.AutomaticCacheInterface} ::AutomaticCacheInterface {::CacheInterface}

namespace eval ::AutomaticCacheInterface {
}


