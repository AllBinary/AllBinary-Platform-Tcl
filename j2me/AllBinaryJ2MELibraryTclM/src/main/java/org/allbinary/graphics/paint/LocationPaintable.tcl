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
# package org.allbinary.graphics.paint

if {[info object isa class ::LocationPaintable]} {
    oo::define ::LocationPaintable superclass ::JObject
} else {
oo::class create ::LocationPaintable {
    superclass ::JObject
}
}

oo::define ::LocationPaintable {
    method initDefaults_LocationPaintable {} {
    }
    method initFields_LocationPaintable {} {
        return
    }

    constructor {} {
        my initDefaults_LocationPaintable
        next
        my initFields_LocationPaintable
    }
    
    

    method paintXY {graphics x y} {
    }
}
jregisterclass {org.allbinary.graphics.paint.LocationPaintable} ::LocationPaintable {::LocationPaintableInterface}

namespace eval ::LocationPaintable {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LocationPaintable new]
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
        return [::LocationPaintable::staticGet_instance]
    }
}


