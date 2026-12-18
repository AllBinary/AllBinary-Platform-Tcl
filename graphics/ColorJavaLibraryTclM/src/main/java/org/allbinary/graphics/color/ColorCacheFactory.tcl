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

if {[info object isa class ::ColorCacheFactory]} {
    oo::define ::ColorCacheFactory superclass ::JObject
} else {
oo::class create ::ColorCacheFactory {
    superclass ::JObject
}
}

oo::define ::ColorCacheFactory {
    method initDefaults_ColorCacheFactory {} {
    }
    method initFields_ColorCacheFactory {} {
        return
    }
    
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.graphics.color.ColorCacheFactory} ::ColorCacheFactory

namespace eval ::ColorCacheFactory {
    variable cacheInterfaceValue {}
    variable cacheInterfaceSet 0
    proc staticGet_cacheInterface {} {
        jclinit
        variable cacheInterfaceValue
        variable cacheInterfaceSet
        if {!$cacheInterfaceSet} {
            set cacheInterfaceSet 1
            set cacheInterfaceValue {}
        }
        return $cacheInterfaceValue
    }
    proc staticSet_cacheInterface {value} {
        jclinit
        variable cacheInterfaceValue
        variable cacheInterfaceSet
        set cacheInterfaceSet 1
        set cacheInterfaceValue $value
    }
    variable jclinitDone 0
    proc jclinit {} {
        variable jclinitDone
        if {$jclinitDone} {return}
        set jclinitDone 1
        # Java static initializer
        set logUtil [::LogUtil::getInstance]
        set commonStrings [::CommonStrings::getInstance]
        set STATIC_BLOCK "Static Block"
        try {
            $logUtil putF [$commonStrings jget START] {::ColorCacheFactory} $STATIC_BLOCK
            ::ColorCacheFactory::staticSet_cacheInterface [::AutomaticCacheInterfaceFactory::getInstance [::ColorCacheableFactory new] [[::CacheTypeFactory::getInstance] jget CACHE] [[::CachePolicyFactory::getInstance] jget THIRTY_MINUTES_TEN_THOUSAND_MAX]]
            $logUtil putF [$commonStrings jget END] {::ColorCacheFactory} $STATIC_BLOCK
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] {::ColorCacheFactory} $STATIC_BLOCK $e
        }
        return
    }
    proc getInstance {} {
        return [::ColorCacheFactory::staticGet_cacheInterface]
    }
}


