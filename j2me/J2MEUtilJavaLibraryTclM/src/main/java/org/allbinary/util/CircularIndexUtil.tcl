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
# package org.allbinary.util

if {[info object isa class ::CircularIndexUtil]} {
    oo::define ::CircularIndexUtil superclass ::JObject
} else {
oo::class create ::CircularIndexUtil {
    superclass ::JObject
}
}

oo::define ::CircularIndexUtil {
    method initDefaults_CircularIndexUtil {} {
        my variable index lastIndex size
        set index 0
        set lastIndex 0
        set size 0
    }
    method initFields_CircularIndexUtil {} {
        my jset index 0
        my jset lastIndex 0
        my jset size 0
        return
    }
    
    constructor {index size} {
        my initDefaults_CircularIndexUtil
        next
        my initFields_CircularIndexUtil
        my setSize $size
        my setIndex $index
    }
    

    method next {} {
        my variable index
        if {[expr {$index >= [my jget lastIndex]}]} {
            my jset index 0
        } else {
            my jpostinc index 1
        }
        return $index
    }
    

    method previous {} {
        my variable index
        if {[expr {$index < 1}]} {
            my jset index [my jget lastIndex]
        } else {
            my jpostinc index -1
        }
        return $index
    }
    

    method setIndex {index} {
        if {[expr {$index > [my jget lastIndex]}]} {
            return
        }
        my jset index $index
    }
    

    method getIndex {} {
        return [my jget index]
    }
    
    
    

    method setSize {size} {
        my jset size $size
        my jset lastIndex [jint [expr {$size - 1}]]
        my jset index 0
    }
    

    method getSize {} {
        return [my jget size]
    }
    

    method toString {} {
        return [jstr [[[[[[[::StringMaker new] append [[::CommonLabels::getInstance] jget INDEX_LABEL]] appendint [my jget index]] append "lastIndex: "] appendint [my jget lastIndex]] append "size: "] appendint [my jget size]]]
    }
}
jregisterclass {org.allbinary.util.CircularIndexUtil} ::CircularIndexUtil

namespace eval ::CircularIndexUtil {
    variable NULL_CIRCULAR_INDEX_UTILValue {}
    variable NULL_CIRCULAR_INDEX_UTILSet 0
    proc staticGet_NULL_CIRCULAR_INDEX_UTIL {} {
        variable NULL_CIRCULAR_INDEX_UTILValue
        variable NULL_CIRCULAR_INDEX_UTILSet
        if {!$NULL_CIRCULAR_INDEX_UTILSet} {
            set NULL_CIRCULAR_INDEX_UTILSet 1
            set NULL_CIRCULAR_INDEX_UTILValue [::CircularIndexUtil new 0 0]
        }
        return $NULL_CIRCULAR_INDEX_UTILValue
    }
    proc staticSet_NULL_CIRCULAR_INDEX_UTIL {value} {
        variable NULL_CIRCULAR_INDEX_UTILValue
        variable NULL_CIRCULAR_INDEX_UTILSet
        set NULL_CIRCULAR_INDEX_UTILSet 1
        set NULL_CIRCULAR_INDEX_UTILValue $value
    }
    proc createInstance {max} {
        return [::CircularIndexUtil new 0 $max]
    }
    proc createInstanceAt {index max} {
        return [::CircularIndexUtil new $index $max]
    }
}


