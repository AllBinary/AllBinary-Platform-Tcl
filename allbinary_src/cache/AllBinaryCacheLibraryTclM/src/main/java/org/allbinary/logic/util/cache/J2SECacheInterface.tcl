# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

if {[info object isa class ::J2SECacheInterface]} {
    oo::define ::J2SECacheInterface superclass ::JObject
} else {
oo::class create ::J2SECacheInterface {
    superclass ::JObject
}
}

oo::define ::J2SECacheInterface {
    method initDefaults_J2SECacheInterface {} {
    }
    method initFields_J2SECacheInterface {} {
        return
    }
    

    method keySet {} {
        ::error [jexception AbstractMethodError keySet]
    }
}
jregisterclass {org.allbinary.logic.util.cache.J2SECacheInterface} ::J2SECacheInterface {::AutomaticCacheInterface}

namespace eval ::J2SECacheInterface {
}


