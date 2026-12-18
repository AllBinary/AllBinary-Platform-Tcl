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
# package org.allbinary.media.image.cache

if {[info object isa class ::BufferedImagePoolSingleton]} {
    oo::define ::BufferedImagePoolSingleton superclass ::JObject
} else {
oo::class create ::BufferedImagePoolSingleton {
    superclass ::JObject
}
}

oo::define ::BufferedImagePoolSingleton {
    method initDefaults_BufferedImagePoolSingleton {} {
    }
    method initFields_BufferedImagePoolSingleton {} {
        return
    }
    
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.media.image.cache.BufferedImagePoolSingleton} ::BufferedImagePoolSingleton

namespace eval ::BufferedImagePoolSingleton {
    variable poolInterfaceValue {}
    variable poolInterfaceSet 0
    proc staticGet_poolInterface {} {
        jclinit
        variable poolInterfaceValue
        variable poolInterfaceSet
        if {!$poolInterfaceSet} {
            set poolInterfaceSet 1
            set poolInterfaceValue {}
        }
        return $poolInterfaceValue
    }
    proc staticSet_poolInterface {value} {
        jclinit
        variable poolInterfaceValue
        variable poolInterfaceSet
        set poolInterfaceSet 1
        set poolInterfaceValue $value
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
        set instance "BufferedImagePoolSingleton"
        try {
            $logUtil putF [$commonStrings jget START] $instance $STATIC_BLOCK
            ::BufferedImagePoolSingleton::staticSet_poolInterface [::PoolInterfaceFactory::getInstance [::BufferedImageCacheableFactory new] [[::PoolTypeFactory::getInstance] jget VECTOR_POOL] [[::CachePolicyFactory::getInstance] jget MAX_TIME_THOUSAND_MAX]]
            $logUtil putF [$commonStrings jget END] $instance $STATIC_BLOCK
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] $instance $STATIC_BLOCK $e
        }
        return
    }
    proc getInstance {} {
        return [::BufferedImagePoolSingleton::staticGet_poolInterface]
    }
}


