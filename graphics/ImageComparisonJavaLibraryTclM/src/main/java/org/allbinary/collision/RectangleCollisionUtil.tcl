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
# package org.allbinary.collision

if {[info object isa class ::RectangleCollisionUtil]} {
    oo::define ::RectangleCollisionUtil superclass ::JObject
} else {
oo::class create ::RectangleCollisionUtil {
    superclass ::JObject
}
}

oo::define ::RectangleCollisionUtil {
    method initDefaults_RectangleCollisionUtil {} {
    }
    method initFields_RectangleCollisionUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
}
jregisterclass {org.allbinary.collision.RectangleCollisionUtil} ::RectangleCollisionUtil

namespace eval ::RectangleCollisionUtil {
    proc isCollision {args} {
        if {[llength $args] == 2 && [joverload $args {Rectangle GPoint}]} {return [isCollision_overload0 {*}$args]}
        if {[llength $args] == 2 && [joverload $args {Rectangle Rectangle}]} {return [isCollision_overload1 {*}$args]}
        if {[llength $args] == 8} {return [isCollision_overload2 {*}$args]}
        if {[llength $args] ni {2 2 8}} {::error [jexception NoSuchMethodError "isCollision with [llength $args] arguments"]}
        ::error "No matching overload for isCollision"
    }
    proc isCollision_overload0 {rectangle point} {
        if {[expr {[expr {[expr {[expr {[$point getX] > [jint [expr {[$rectangle jget x] + [$rectangle getWidth]}]]}] || [expr {[$point getY] > [jint [expr {[$rectangle jget y] + [$rectangle getHeight]}]]}]}] || [expr {[$point getX] < [$rectangle jget x]}]}] || [expr {[$point getY] < [$rectangle jget y]}]}]} {
            return false
        } else {
            return true
        }
    }
    proc isCollision_overload1 {rectangle1 rectangle2} {
        return [::RectangleCollisionUtil::isCollision [$rectangle1 jget x] [$rectangle1 jget y] [jint [expr {[$rectangle1 jget x] + [$rectangle1 jget width]}]] [jint [expr {[$rectangle1 jget y] + [$rectangle1 jget height]}]] [$rectangle2 jget x] [$rectangle2 jget y] [jint [expr {[$rectangle2 jget x] + [$rectangle2 jget width]}]] [jint [expr {[$rectangle2 jget y] + [$rectangle2 jget height]}]]]
    }
    proc isCollision_overload2 {rectX1 rectY1 rectX2 rectY2 rect2X1 rect2Y1 rect2X2 rect2Y2} {
        if {[expr {[expr {[expr {[expr {$rect2X1 >= $rectX2}] || [expr {$rect2Y1 >= $rectY2}]}] || [expr {$rect2X2 <= $rectX1}]}] || [expr {$rect2Y2 <= $rectY1}]}]} {
            return false
        } else {
            return true
        }
    }
}


