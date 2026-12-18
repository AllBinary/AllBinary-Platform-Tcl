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

if {[info object isa class ::BasicColorCacheFactory]} {
    oo::define ::BasicColorCacheFactory superclass ::JObject
} else {
oo::class create ::BasicColorCacheFactory {
    superclass ::JObject
}
}

oo::define ::BasicColorCacheFactory {
    method initDefaults_BasicColorCacheFactory {} {
        my variable hashtable
        set hashtable {}
    }
    method initFields_BasicColorCacheFactory {} {
        my jset hashtable [[::StdUtil::getInstance] createHashtable]
        return
    }
    
    
    constructor {} {
        my initDefaults_BasicColorCacheFactory
        next
        my initFields_BasicColorCacheFactory
    }
    

    method add {basicDefaultColor} {
        [my jget hashtable] put [junbox $basicDefaultColor intValue] $basicDefaultColor
    }
    

    method getAndOrCreate {integer} {
        my variable hashtable
        set basicColor [$hashtable get $integer]
        if {[expr {$basicColor eq {}}]} {
            set basicColor [[::BasicColorFactory::getInstance] createInstance [junbox $integer intValue]]
            $hashtable put $integer $basicColor
        }
        return $basicColor
    }
}
jregisterclass {org.allbinary.graphics.color.BasicColorCacheFactory} ::BasicColorCacheFactory

namespace eval ::BasicColorCacheFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BasicColorCacheFactory new]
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
        return [::BasicColorCacheFactory::staticGet_instance]
    }
}


