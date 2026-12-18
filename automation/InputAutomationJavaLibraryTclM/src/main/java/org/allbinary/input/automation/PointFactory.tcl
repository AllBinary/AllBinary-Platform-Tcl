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
# package org.allbinary.input.automation

if {[info object isa class ::PointFactory]} {
    oo::define ::PointFactory superclass ::JObject
} else {
oo::class create ::PointFactory {
    superclass ::JObject
}
}

oo::define ::PointFactory {
    method initDefaults_PointFactory {} {
    }
    method initFields_PointFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.automation.PointFactory} ::PointFactory

namespace eval ::PointFactory {
    variable pointArrayValue {}
    variable pointArraySet 0
    proc staticGet_pointArray {} {
        variable pointArrayValue
        variable pointArraySet
        if {!$pointArraySet} {
            set pointArraySet 1
            set pointArrayValue [jarrayof 3000 {jarray 3000 {}}]
        }
        return $pointArrayValue
    }
    proc staticSet_pointArray {value} {
        variable pointArrayValue
        variable pointArraySet
        set pointArraySet 1
        set pointArrayValue $value
    }
    proc getInstance {x y} {
        set point [{*}[[::PointFactory::staticGet_pointArray] rowCommand $x] get $y]
        if {[expr {$point eq {}}]} {
            {*}[[::PointFactory::staticGet_pointArray] rowCommand $x] set $y [::Point new $x $y]
            set point [{*}[[::PointFactory::staticGet_pointArray] rowCommand $x] get $y]
        }
        return $point
    }
}


