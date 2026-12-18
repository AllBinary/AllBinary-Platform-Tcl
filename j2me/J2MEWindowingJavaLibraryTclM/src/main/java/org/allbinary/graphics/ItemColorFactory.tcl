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
# package org.allbinary.graphics

if {[info object isa class ::ItemColorFactory]} {
    oo::define ::ItemColorFactory superclass ::JObject
} else {
oo::class create ::ItemColorFactory {
    superclass ::JObject
}
}

oo::define ::ItemColorFactory {
    method initDefaults_ItemColorFactory {} {
        my variable INVERT_PAINT PAINT TEXT_FIELD_NO_FOCUS
        set INVERT_PAINT 0
        set PAINT 0
        set TEXT_FIELD_NO_FOCUS 0
    }
    method initFields_ItemColorFactory {} {
        my jset INVERT_PAINT [jint 0xFF000000]
        my jset PAINT [jint 0xFFe07718]
        my jset TEXT_FIELD_NO_FOCUS 0x7F7F7F
        return
    }

    constructor {} {
        my initDefaults_ItemColorFactory
        next
        my initFields_ItemColorFactory
    }
    
}
jregisterclass {org.allbinary.graphics.ItemColorFactory} ::ItemColorFactory

namespace eval ::ItemColorFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ItemColorFactory new]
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
        return [::ItemColorFactory::staticGet_instance]
    }
}


