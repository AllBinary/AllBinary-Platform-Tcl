# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.graphics.geography.map.topview

if {[info object isa class ::BasicTopViewGeographicMapStrings]} {
    oo::define ::BasicTopViewGeographicMapStrings superclass ::JObject
} else {
oo::class create ::BasicTopViewGeographicMapStrings {
    superclass ::JObject
}
}

oo::define ::BasicTopViewGeographicMapStrings {
    method initDefaults_BasicTopViewGeographicMapStrings {} {
        my variable DEFAULT OTHER WALL OFF_MAP FLOOR DOOR STAIRS_UP STAIRS_DOWN
        set DEFAULT {}
        set OTHER {}
        set WALL {}
        set OFF_MAP {}
        set FLOOR {}
        set DOOR {}
        set STAIRS_UP {}
        set STAIRS_DOWN {}
    }
    method initFields_BasicTopViewGeographicMapStrings {} {
        my jset DEFAULT "Default"
        my jset OTHER "Other"
        my jset WALL "Wall"
        my jset OFF_MAP "OffMap"
        my jset FLOOR "Floor"
        my jset DOOR "Door"
        my jset STAIRS_UP "StairsUp"
        my jset STAIRS_DOWN "StairsDown"
        return
    }

    constructor {} {
        my initDefaults_BasicTopViewGeographicMapStrings
        next
        my initFields_BasicTopViewGeographicMapStrings
    }
    
}
jregisterclass {org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapStrings} ::BasicTopViewGeographicMapStrings

namespace eval ::BasicTopViewGeographicMapStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BasicTopViewGeographicMapStrings new]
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
        return [::BasicTopViewGeographicMapStrings::staticGet_instance]
    }
}


