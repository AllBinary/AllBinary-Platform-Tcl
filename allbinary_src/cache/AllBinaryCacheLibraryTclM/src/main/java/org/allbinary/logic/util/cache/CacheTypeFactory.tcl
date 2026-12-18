# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

if {[info object isa class ::CacheTypeFactory]} {
    oo::define ::CacheTypeFactory superclass ::JObject
} else {
oo::class create ::CacheTypeFactory {
    superclass ::JObject
}
}

oo::define ::CacheTypeFactory {
    method initDefaults_CacheTypeFactory {} {
        my variable NO_CACHE CACHE SET CACHE_VECTOR
        set NO_CACHE {}
        set CACHE {}
        set SET {}
        set CACHE_VECTOR {}
    }
    method initFields_CacheTypeFactory {} {
        my jset NO_CACHE [::CacheType new [[::StringUtil::getInstance] jget EMPTY_STRING] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        my jset CACHE [::CacheType new [[::StringUtil::getInstance] jget EMPTY_STRING] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        my jset SET [::CacheType new [[::StringUtil::getInstance] jget EMPTY_STRING] "Set"]
        my jset CACHE_VECTOR [::CacheType new [[::StringUtil::getInstance] jget EMPTY_STRING] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        return
    }

    constructor {} {
        my initDefaults_CacheTypeFactory
        next
        my initFields_CacheTypeFactory
    }
    
}
jregisterclass {org.allbinary.logic.util.cache.CacheTypeFactory} ::CacheTypeFactory

namespace eval ::CacheTypeFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CacheTypeFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::CacheTypeFactory::staticGet_instance]
    }
}


