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
# package org.allbinary.opengles

if {[info object isa class ::GLUtil]} {
    oo::define ::GLUtil superclass ::JObject
} else {
oo::class create ::GLUtil {
    superclass ::JObject
}
}

oo::define ::GLUtil {
    method initDefaults_GLUtil {} {
        my variable BYTES_PER_FLOAT NULL_FLOAT_BUFFER
        set BYTES_PER_FLOAT 0
        set NULL_FLOAT_BUFFER {}
    }
    method initFields_GLUtil {} {
        my jset BYTES_PER_FLOAT 4
        my jset NULL_FLOAT_BUFFER [[::ByteBuffer::allocateDirect 0] asFloatBuffer]
        return
    }

    constructor {} {
        my initDefaults_GLUtil
        next
        my initFields_GLUtil
    }
    
    

    method makeFloatBuffer3 {p_a p_b p_c} {
        set b [::ByteBuffer::allocateDirect [jint [expr {3 * [my jget BYTES_PER_FLOAT]}]]]
        $b order [::ByteOrder::nativeOrder]
        set buffer [$b asFloatBuffer]
        $buffer put $p_a
        $buffer put $p_b
        $buffer put $p_c
        my position $buffer 0
        return $buffer
    }
    

    method makeFloatBuffer4 {p_a p_b p_c p_d} {
        set b [::ByteBuffer::allocateDirect [jint [expr {4 * [my jget BYTES_PER_FLOAT]}]]]
        $b order [::ByteOrder::nativeOrder]
        set buffer [$b asFloatBuffer]
        $buffer put $p_a
        $buffer put $p_b
        $buffer put $p_c
        $buffer put $p_d
        my position $buffer 0
        return $buffer
    }
    

    method makeFloatBuffer {byteBuffer} {
        set b [::ByteBuffer::allocateDirect [expr {[$byteBuffer limit] * [my jget BYTES_PER_FLOAT]}]]
        $b order [::ByteOrder::nativeOrder]
        set buffer [$b asFloatBuffer]
        set unsigned 0
        set v 0.0
        while {[$byteBuffer hasRemaining]} {
            set unsigned [expr {[jint [$byteBuffer get]] & 0xFF}]
            set v [expr {[expr {double($unsigned)}] / 255.0}]
            $buffer put $v
        }
        my position $buffer 0
        return $buffer
    }
    

    method position {buffer newPosition} {
        return [$buffer position $newPosition]
    }
    

    method rotateUVs {uvs angleDegrees pivotU pivotV} {
        set angleRad [expr {toRadians([expr {double($angleDegrees)}])}]
        set cosA [expr {cos($angleRad)}]
        set sinA [expr {sin($angleRad)}]
        for {set i 0} {[expr {$i < [$uvs length]}]} {set i [jint [expr {$i + 2}]]} {
            set u [$uvs get $i]
            set v [$uvs get [jint [expr {$i + 1}]]]
            set du [expr {$u - $pivotU}]
            set dv [expr {$v - $pivotV}]
            set ru [expr {[expr {double([expr {[expr {[expr {double($du)}] * $cosA}] - [expr {[expr {double($dv)}] * $sinA}]}])}] + $pivotU}]
            set rv [expr {[expr {double([expr {[expr {[expr {double($du)}] * $sinA}] + [expr {[expr {double($dv)}] * $cosA}]}])}] + $pivotV}]
            $uvs set $i $ru
            $uvs set [jint [expr {$i + 1}]] $rv
        }
    }
}
jregisterclass {org.allbinary.opengles.GLUtil} ::GLUtil

namespace eval ::GLUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GLUtil new]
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
        return [::GLUtil::staticGet_instance]
    }
}


