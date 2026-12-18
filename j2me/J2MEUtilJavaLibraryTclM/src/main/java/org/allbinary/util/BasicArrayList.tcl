# Generated Code Do Not Modify
# package org.allbinary.util

#This is a very fast and simple resizable list.
if {[info object isa class ::BasicArrayList]} {
    oo::define ::BasicArrayList superclass ::JObject
} else {
oo::class create ::BasicArrayList {
    superclass ::JObject
}
}

oo::define ::BasicArrayList {
    method initDefaults_BasicArrayList {} {
        my variable arrayUtil objectArray currentIndex
        set arrayUtil {}
        set objectArray {}
        set currentIndex 0
    }
    method initFields_BasicArrayList {} {
        my jset arrayUtil [::ArrayUtil::getInstance]
        
        my jset currentIndex 0
        return
    }
    
    constructor {objectArray} {
        my initDefaults_BasicArrayList
        next
        my initFields_BasicArrayList
        my jset objectArray $objectArray
    }
    

    method addAt {index element} {
        my variable objectArray currentIndex
        if {[expr {[expr {$index > $currentIndex}] || [expr {$index < 0}]}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [[::CommonLabels::getInstance] jget INDEX_LABEL]
            $stringBuffer appendint $index
            $stringBuffer append [::BasicArrayList::staticGet_SIZE]
            $stringBuffer appendint $currentIndex
            ::error [jexception IndexOutOfBoundsException [jstr $stringBuffer]]
        }
        my ensureCapacity [jint [expr {$currentIndex + 1}]]
        jarraycopy $objectArray $index $objectArray [jint [expr {$index + 1}]] [jint [expr {$currentIndex - $index}]]
        $objectArray set $index $element
        my jpostinc currentIndex 1
    }
    

    method add {anyType} {
        my variable currentIndex
        my ensureCapacity [jint [expr {$currentIndex + 1}]]
        [my jget objectArray] set [my jpostinc currentIndex 1] $anyType
        return true
    }
    

    method removeAt {index} {
        my variable objectArray currentIndex
        if {[expr {$index >= $currentIndex}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [[::CommonLabels::getInstance] jget INDEX_LABEL]
            $stringBuffer appendint $index
            $stringBuffer append [::BasicArrayList::staticGet_SIZE]
            $stringBuffer appendint $currentIndex
            ::error [jexception IndexOutOfBoundsException [jstr $stringBuffer]]
        }
        set oldValue [$objectArray get $index]
        set numMoved [jint [expr {[jint [expr {$currentIndex - $index}]] - 1}]]
        if {[expr {$numMoved > 0}]} {
            jarraycopy $objectArray [jint [expr {$index + 1}]] $objectArray $index $numMoved
        }
        $objectArray set [my jpreinc currentIndex -1] {}
        return $oldValue
    }
    

    method remove {anyType} {
        my variable objectArray currentIndex
        if {[expr {$anyType eq {}}]} {
            for {set index 0} {[expr {$index < $currentIndex}]} {jpostincr index 1} {
                if {[expr {[$objectArray get $index] eq {}}]} {
                    set numMoved [jint [expr {[jint [expr {$currentIndex - $index}]] - 1}]]
                    if {[expr {$numMoved > 0}]} {
                        jarraycopy $objectArray [jint [expr {$index + 1}]] $objectArray $index $numMoved
                    }
                    $objectArray set [my jpreinc currentIndex -1] {}
                    return true
                }
            }
        } else {
            for {set index 0} {[expr {$index < $currentIndex}]} {jpostincr index 1} {
                if {[expr {[expr {$anyType eq [$objectArray get $index]}] || [jequals $anyType [$objectArray get $index]]}]} {
                    set numMoved [jint [expr {[jint [expr {$currentIndex - $index}]] - 1}]]
                    if {[expr {$numMoved > 0}]} {
                        jarraycopy $objectArray [jint [expr {$index + 1}]] $objectArray $index $numMoved
                    }
                    $objectArray set [my jpreinc currentIndex -1] {}
                    return true
                }
            }
        }
        return false
    }
    

    method removeAll2 {list} {
        set result true
        set size [$list size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            if {[my remove [$list get $index]]} {
            } else {
                set result false
            }
        }
        return $result
    }
    

    method addAll2 {list} {
        my variable currentIndex
        my ensureCapacity [expr {$currentIndex + [$list jget currentIndex]}]
        set listSize [$list jget currentIndex]
        for {set index 0} {[expr {$index < $listSize}]} {jpostincr index 1} {
            [my jget objectArray] set [my jpostinc currentIndex 1] [[$list jget objectArray] get $index]
        }
        return true
    }
    

    method addAllList {list} {
        set newObjectArray [$list toArray]
        return [my addAll $newObjectArray]
    }
    

    method addAll {newObjectArray} {
        my variable currentIndex
        set numSize [$newObjectArray length]
        my ensureCapacity [jint [expr {$currentIndex + $numSize}]]
        jarraycopy $newObjectArray 0 [my jget objectArray] $currentIndex $numSize
        my jset currentIndex [jint [expr {$currentIndex + $numSize}]]
        return [expr {$numSize != 0}]
    }
    

    method ensureCapacity {minSize} {
        my variable objectArray
        set oldCapacity [$objectArray length]
        if {[expr {$minSize > $oldCapacity}]} {
            set newCapacity [jint [expr {[expr {[jint [expr {$oldCapacity * 3}]] >> 1}] + 1}]]
            if {[expr {$newCapacity < $minSize}]} {
                set newCapacity $minSize
            }
            my jset objectArray [[my jget arrayUtil] copyOf $objectArray $newCapacity]
        }
    }
    

    method trimToSize {} {
        my variable objectArray currentIndex
        set oldCapacity [$objectArray length]
        if {[expr {$currentIndex < $oldCapacity}]} {
            my jset objectArray [[my jget arrayUtil] copyOf $objectArray $currentIndex]
        }
    }
    

    method indexOf {anyType} {
        my variable objectArray currentIndex
        if {[expr {$anyType eq {}}]} {
            for {set i 0} {[expr {$i < $currentIndex}]} {jpostincr i 1} {
                if {[expr {[$objectArray get $i] eq {}}]} {
                    return $i
                }
            }
        } else {
            for {set i 0} {[expr {$i < $currentIndex}]} {jpostincr i 1} {
                if {[jequals $anyType [$objectArray get $i]]} {
                    return $i
                }
            }
        }
        return [expr {-1}]
    }
    

    method lastIndexOf {anyType} {
        my variable objectArray currentIndex
        if {[expr {$anyType eq {}}]} {
            for {set i [jint [expr {$currentIndex - 1}]]} {[expr {$i >= 0}]} {jpostincr i -1} {
                if {[expr {[$objectArray get $i] eq {}}]} {
                    return $i
                }
            }
        } else {
            for {set i [jint [expr {$currentIndex - 1}]]} {[expr {$i >= 0}]} {jpostincr i -1} {
                if {[jequals $anyType [$objectArray get $i]]} {
                    return $i
                }
            }
        }
        return [expr {-1}]
    }
    

    method get {index} {
        my variable currentIndex
        if {[expr {$index >= $currentIndex}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [[::CommonLabels::getInstance] jget INDEX_LABEL]
            $stringBuffer appendint $index
            $stringBuffer append [::BasicArrayList::staticGet_SIZE]
            $stringBuffer appendint $currentIndex
            ::error [jexception IndexOutOfBoundsException [jstr $stringBuffer]]
        }
        return [[my jget objectArray] get $index]
    }
    

    method set {index element} {
        my variable objectArray currentIndex
        if {[expr {$index >= $currentIndex}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [[::CommonLabels::getInstance] jget INDEX_LABEL]
            $stringBuffer appendint $index
            $stringBuffer append [::BasicArrayList::staticGet_SIZE]
            $stringBuffer appendint $currentIndex
            ::error [jexception IndexOutOfBoundsException [jstr $stringBuffer]]
        }
        set oldValue [$objectArray get $index]
        $objectArray set $index $element
        return $oldValue
    }
    

    method clear {} {
        my variable currentIndex
        for {set i 0} {[expr {$i < $currentIndex}]} {jpostincr i 1} {
            [my jget objectArray] set $i {}
        }
        my jset currentIndex 0
    }
    

    method size {} {
        return [my jget currentIndex]
    }
    

    method isEmpty {} {
        return [expr {[my jget currentIndex] == 0}]
    }
    

    method contains {anyType} {
        return [expr {[my indexOf $anyType] >= 0}]
    }
    

    method toArray {} {
        return [[my jget arrayUtil] copyOf [my jget objectArray] [my jget currentIndex]]
    }
    

    method toArrayType {objectArray} {
        my variable currentIndex
        if {[expr {[$objectArray length] < $currentIndex}]} {
            return [[my jget arrayUtil] copyOfType [my jget objectArray] $currentIndex [jclassname $objectArray]]
        }
        jarraycopy [my jget objectArray] 0 $objectArray 0 $currentIndex
        if {[expr {[$objectArray length] > $currentIndex}]} {
            $objectArray set $currentIndex {}
        }
        return $objectArray
    }
    

    method clone {} {
        set size [my size]
        set list [::BasicArrayListS new $size]
        set anyType {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set anyType [[my jget objectArray] get $index]
            $list add $anyType
        }
        return $list
    }
    

    method toString {} {
        set COMMA_SEP [[::CommonSeps::getInstance] jget COMMA_SEP]
        set stringBuffer [::StringMaker new]
        for {set index 0} {[expr {$index < [my jget currentIndex]}]} {jpostincr index 1} {
            $stringBuffer append [jstr [[my jget objectArray] get $index]]
            $stringBuffer append $COMMA_SEP
        }
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.util.BasicArrayList} ::BasicArrayList

namespace eval ::BasicArrayList {
    variable SIZEValue {}
    variable SIZESet 0
    proc staticGet_SIZE {} {
        variable SIZEValue
        variable SIZESet
        if {!$SIZESet} {
            set SIZESet 1
            set SIZEValue ", Size: "
        }
        return $SIZEValue
    }
    proc staticSet_SIZE {value} {
        variable SIZEValue
        variable SIZESet
        set SIZESet 1
        set SIZEValue $value
    }
}


