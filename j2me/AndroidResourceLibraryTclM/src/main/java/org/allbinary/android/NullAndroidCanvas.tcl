# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.android

if {[info object isa class ::NullAndroidCanvas]} {
    oo::define ::NullAndroidCanvas superclass ::JObject
} else {
oo::class create ::NullAndroidCanvas {
    superclass ::JObject
}
}

oo::define ::NullAndroidCanvas {
    method initDefaults_NullAndroidCanvas {} {
    }
    method initFields_NullAndroidCanvas {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.android.NullAndroidCanvas} ::NullAndroidCanvas

namespace eval ::NullAndroidCanvas {
    variable NULL_CANVASValue {}
    variable NULL_CANVASSet 0
    proc staticGet_NULL_CANVAS {} {
        variable NULL_CANVASValue
        variable NULL_CANVASSet
        if {!$NULL_CANVASSet} {
            set NULL_CANVASSet 1
            set NULL_CANVASValue [::Canvas new]
        }
        return $NULL_CANVASValue
    }
    proc staticSet_NULL_CANVAS {value} {
        variable NULL_CANVASValue
        variable NULL_CANVASSet
        set NULL_CANVASSet 1
        set NULL_CANVASValue $value
    }
    variable NULL_MEDIA_PLAYERValue {}
    variable NULL_MEDIA_PLAYERSet 0
    proc staticGet_NULL_MEDIA_PLAYER {} {
        variable NULL_MEDIA_PLAYERValue
        variable NULL_MEDIA_PLAYERSet
        if {!$NULL_MEDIA_PLAYERSet} {
            set NULL_MEDIA_PLAYERSet 1
            set NULL_MEDIA_PLAYERValue [::MediaPlayer new]
        }
        return $NULL_MEDIA_PLAYERValue
    }
    proc staticSet_NULL_MEDIA_PLAYER {value} {
        variable NULL_MEDIA_PLAYERValue
        variable NULL_MEDIA_PLAYERSet
        set NULL_MEDIA_PLAYERSet 1
        set NULL_MEDIA_PLAYERValue $value
    }
}


