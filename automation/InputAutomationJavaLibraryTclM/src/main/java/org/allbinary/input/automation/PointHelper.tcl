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

if {[info object isa class ::PointHelper]} {
    oo::define ::PointHelper superclass ::JObject
} else {
oo::class create ::PointHelper {
    superclass ::JObject
}
}

oo::define ::PointHelper {
    method initDefaults_PointHelper {} {
    }
    method initFields_PointHelper {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.automation.PointHelper} ::PointHelper

namespace eval ::PointHelper {
    variable twoValue {}
    variable twoSet 0
    proc staticGet_two {} {
        variable twoValue
        variable twoSet
        if {!$twoSet} {
            set twoSet 1
            set twoValue 2.0
        }
        return $twoValue
    }
    proc staticSet_two {value} {
        variable twoValue
        variable twoSet
        set twoSet 1
        set twoValue $value
    }
    proc getCenterPoint {rectangle} {
        set x [expr {[expr {double([$rectangle getX])}] + [expr {[expr {double([$rectangle getWidth])}] / [::PointHelper::staticGet_two]}]}]
        set y [expr {[expr {double([$rectangle getY])}] + [expr {[expr {double([$rectangle getHeight])}] / [::PointHelper::staticGet_two]}]}]
        return [::PointFactory::getInstance [jint [jd2i $x]] [jint [jd2i $y]]]
    }
}


