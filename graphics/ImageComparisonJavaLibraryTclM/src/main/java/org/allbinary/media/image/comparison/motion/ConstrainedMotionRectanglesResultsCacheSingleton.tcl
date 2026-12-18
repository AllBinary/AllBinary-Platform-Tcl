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
# package org.allbinary.media.image.comparison.motion

if {[info object isa class ::ConstrainedMotionRectanglesResultsCacheSingleton]} {
    oo::define ::ConstrainedMotionRectanglesResultsCacheSingleton superclass ::JObject
} else {
oo::class create ::ConstrainedMotionRectanglesResultsCacheSingleton {
    superclass ::JObject
}
}

oo::define ::ConstrainedMotionRectanglesResultsCacheSingleton {
    method initDefaults_ConstrainedMotionRectanglesResultsCacheSingleton {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_ConstrainedMotionRectanglesResultsCacheSingleton {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_ConstrainedMotionRectanglesResultsCacheSingleton
        next
        my initFields_ConstrainedMotionRectanglesResultsCacheSingleton
    }
    
}
jregisterclass {org.allbinary.media.image.comparison.motion.ConstrainedMotionRectanglesResultsCacheSingleton} ::ConstrainedMotionRectanglesResultsCacheSingleton

namespace eval ::ConstrainedMotionRectanglesResultsCacheSingleton {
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
        set instance "MotionRectanglesResultsCacheSingleton"
        try {
            $logUtil putF [$commonStrings jget START] $instance $STATIC_BLOCK
            ::ConstrainedMotionRectanglesResultsCacheSingleton::staticSet_cacheInterface [::CacheInterfaceFactory::getInstance [[::CacheTypeFactory::getInstance] jget CACHE] [[::CachePolicyFactory::getInstance] jget ONE_MINUTE_FIVE_MAX]]
            $logUtil putF [$commonStrings jget END] $instance $STATIC_BLOCK
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] $instance $STATIC_BLOCK $e
        }
        return
    }
    proc getInstance {} {
        return [::ConstrainedMotionRectanglesResultsCacheSingleton::staticGet_cacheInterface]
    }
}


