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

if {[info object isa class ::BufferedImageInfoFactory]} {
    oo::define ::BufferedImageInfoFactory superclass ::JObject
} else {
oo::class create ::BufferedImageInfoFactory {
    superclass ::JObject
}
}

oo::define ::BufferedImageInfoFactory {
    method initDefaults_BufferedImageInfoFactory {} {
    }
    method initFields_BufferedImageInfoFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.media.image.cache.BufferedImageInfoFactory} ::BufferedImageInfoFactory

namespace eval ::BufferedImageInfoFactory {
    variable hashMapValue {}
    variable hashMapSet 0
    proc staticGet_hashMap {} {
        variable hashMapValue
        variable hashMapSet
        if {!$hashMapSet} {
            set hashMapSet 1
            set hashMapValue [[::StdUtil::getInstance] createHashMap]
        }
        return $hashMapValue
    }
    proc staticSet_hashMap {value} {
        variable hashMapValue
        variable hashMapSet
        set hashMapSet 1
        set hashMapValue $value
    }
    proc getInstance {width height type} {
        set stringbuffer [::StringMaker new]
        $stringbuffer appendint $width
        $stringbuffer appendint $height
        $stringbuffer appendint $type
        set key [jstr $stringbuffer]
        set bufferedImageInfo [[::BufferedImageInfoFactory::staticGet_hashMap] get $key]
        if {[expr {$bufferedImageInfo eq {}}]} {
            set bufferedImageInfo [::BufferedImageInfo new $width $height $type]
            [::BufferedImageInfoFactory::staticGet_hashMap] put $key $bufferedImageInfo
        }
        return $bufferedImageInfo
    }
}


