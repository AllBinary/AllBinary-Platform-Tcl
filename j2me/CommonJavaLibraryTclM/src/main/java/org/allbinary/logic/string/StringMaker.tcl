# Generated Code Do Not Modify
# package org.allbinary.logic.string

if {[info object isa class ::StringMaker]} {
    oo::define ::StringMaker superclass ::JObject
} else {
oo::class create ::StringMaker {
    superclass ::JObject
}
}

oo::define ::StringMaker {
    method initDefaults_StringMaker {} {
        my variable charArray currentLength
        set charArray {}
        set currentLength 0
    }
    method initFields_StringMaker {} {
        
        
        return
    }
    
    constructor {} {
        my initDefaults_StringMaker
        next
        my jset charArray [jarray 20 0 {CHAR}]
    }
    

    method append {string} {
        my variable currentLength
        set stringLength [string length $string]
        my ensureCapacity [jint [expr {$currentLength + $stringLength}]]
        jgetchars $string 0 $stringLength [my jget charArray] $currentLength
        my jset currentLength [jint [expr {$currentLength + $stringLength}]]
        return [self]
    }
    

    method appendchar {c} {
        my variable currentLength
        my ensureCapacity [jint [expr {$currentLength + 1}]]
        [my jget charArray] set [my jpostinc currentLength 1] $c
        return [self]
    }
    

    method appendCharArray {charArray start end} {
        my variable currentLength
        my ensureCapacity [jint [expr {$currentLength + [jint [expr {$end - $start}]]}]]
        for {set index $start} {[expr {$index < $end}]} {jpostincr index 1} {
            [my jget charArray] set [my jpostinc currentLength 1] [$charArray get $index]
        }
        return [self]
    }
    

    method appendbyte {b} {
        my append [jstr $b]
        return [self]
    }
    

    method appendshort {b} {
        my append [jstr $b]
        return [self]
    }
    

    method appendint {i} {
        my append [jstr $i]
        return [self]
    }
    

    method appendlong {l} {
        my append [jstr $l]
        return [self]
    }
    

    method appendfloat {f} {
        my append [jstr $f]
        return [self]
    }
    

    method appendboolean {bool} {
        my variable charArray currentLength
        if {$bool} {
            my ensureCapacity [jint [expr {$currentLength + 4}]]
            $charArray set [my jpostinc currentLength 1] [scan "t" %c]
            $charArray set [my jpostinc currentLength 1] [scan "r" %c]
            $charArray set [my jpostinc currentLength 1] [scan "u" %c]
            $charArray set [my jpostinc currentLength 1] [scan "e" %c]
        } else {
            my ensureCapacity [jint [expr {$currentLength + 5}]]
            $charArray set [my jpostinc currentLength 1] [scan "f" %c]
            $charArray set [my jpostinc currentLength 1] [scan "a" %c]
            $charArray set [my jpostinc currentLength 1] [scan "l" %c]
            $charArray set [my jpostinc currentLength 1] [scan "s" %c]
            $charArray set [my jpostinc currentLength 1] [scan "e" %c]
        }
        return [self]
    }
    

    method ensureCapacity {minSize} {
        my variable charArray
        set oldCapacity [$charArray length]
        if {[expr {$minSize > $oldCapacity}]} {
            set newCapacity [jint [expr {$oldCapacity * 3}]]
            if {[expr {$newCapacity < $minSize}]} {
                set newCapacity $minSize
            }
            set copy [jarray $newCapacity 0 {CHAR}]
            set min [my min [$charArray length] $newCapacity]
            jarraycopy $charArray 0 $copy 0 $min
            my jset charArray $copy
        }
    }
    

    method min {value value2} {
        return [expr {[expr {$value <= $value2}] ? $value : $value2}]
    }
    

    method delete {start end} {
        my jset currentLength [jint [expr {[my jget currentLength] - [jint [expr {$end - $start}]]}]]
        return [self]
    }
    

    method length {} {
        return [my jget currentLength]
    }
    

    method toString {} {
        return [jfromchars [my jget charArray] 0 [my jget currentLength]]
    }
}
jregisterclass {org.allbinary.logic.string.StringMaker} ::StringMaker

namespace eval ::StringMaker {
}


