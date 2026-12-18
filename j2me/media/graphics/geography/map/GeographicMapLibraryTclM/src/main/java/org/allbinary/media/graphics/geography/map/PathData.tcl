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
# package org.allbinary.media.graphics.geography.map

if {[info object isa class ::PathData]} {
    oo::define ::PathData superclass ::JObject
} else {
oo::class create ::PathData {
    superclass ::JObject
}
}

oo::define ::PathData {
    method initDefaults_PathData {} {
        my variable OFFSET
        set OFFSET 0
    }
    method initFields_PathData {} {
        my jset OFFSET 400
        return
    }

    constructor {} {
        my initDefaults_PathData
        next
        my initFields_PathData
    }
    
}
jregisterclass {org.allbinary.media.graphics.geography.map.PathData} ::PathData

namespace eval ::PathData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PathData new]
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
        return [::PathData::staticGet_instance]
    }
}


