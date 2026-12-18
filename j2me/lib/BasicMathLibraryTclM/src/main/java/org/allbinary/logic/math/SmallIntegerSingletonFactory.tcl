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
# package org.allbinary.logic.math

if {[info object isa class ::SmallIntegerSingletonFactory]} {
    oo::define ::SmallIntegerSingletonFactory superclass ::JObject
} else {
oo::class create ::SmallIntegerSingletonFactory {
    superclass ::JObject
}
}

oo::define ::SmallIntegerSingletonFactory {
    method initDefaults_SmallIntegerSingletonFactory {} {
        my variable NEGATIVE_MAX POSITIVE_MAX INTEGER_ARRAY STRING_ARRAY MIN lastMin lastNegativeMin
        set NEGATIVE_MAX 0
        set POSITIVE_MAX 0
        set INTEGER_ARRAY {}
        set STRING_ARRAY {}
        set MIN 0
        set lastMin 0
        set lastNegativeMin 0
    }
    method initFields_SmallIntegerSingletonFactory {} {
        my jset NEGATIVE_MAX 500
        my jset POSITIVE_MAX 0x2D1
        my jset INTEGER_ARRAY [jarray [jint [expr {[my jget NEGATIVE_MAX] + [my jget POSITIVE_MAX]}]] {} {ClassOrInterfaceType}]
        my jset STRING_ARRAY [jarray [jint [expr {[my jget NEGATIVE_MAX] + [my jget POSITIVE_MAX]}]] {} {ClassOrInterfaceType}]
        my jset MIN 0
        my jset lastMin 0
        my jset lastNegativeMin 0
        return
    }
    
    

    method getMin {} {
        my variable MIN
        set minAllowed [my getMinAllowed]
        if {[expr {$MIN <= $minAllowed}]} {
            if {[::J2MEUtil::isJ2ME]} {
            } elseif {[::AndroidUtil::isAndroid]} {
                set logUtil [::LogUtil::getInstance]
                $logUtil putF [jstr [[[::StringMaker new] append "Android InputFactory was initialized before GameMidlet: "] appendint $MIN]] [self] "getMin"
                my initWithRange 0x291 6
            } else {
                set logUtil [::LogUtil::getInstance]
                $logUtil putF [jstr [[[::StringMaker new] append "InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: "] appendint $MIN]] [self] "getMin"
                my initWithRange 0x2D0 6
            }
        }
        if {[expr {$MIN <= $minAllowed}]} {
            set logUtil [::LogUtil::getInstance]
            $logUtil put "This means you loaded the InputFactory before determining the platform input size requirements." [self] "getMin" [jexception Exception {}]
        }
        return $MIN
    }
    

    method getMinAllowed {} {
        if {[::J2MEUtil::isJ2ME]} {
            return 0
        } else {
            if {[::AndroidUtil::isAndroid]} {
                return 0x101
            } else {
                return 23
            }
        }
    }
    

    method initWithRange {value negativeValue} {
        my variable INTEGER_ARRAY lastMin lastNegativeMin
        for {set index [jint [expr {$value - 1}]]} {[expr {$index >= $lastMin}]} {jpostincr index -1} {
            $INTEGER_ARRAY set [jint [expr {$index + [my jget NEGATIVE_MAX]}]] $index
        }
        for {set index [jint [expr {$negativeValue - 1}]]} {[expr {$index >= $lastNegativeMin}]} {jpostincr index -1} {
            $INTEGER_ARRAY set $index [expr {-$index}]
        }
        if {[expr {$lastMin < $value}]} {
            my jset lastMin $value
            my jset MIN $value
        }
        if {[expr {$lastNegativeMin < $negativeValue}]} {
            my jset lastNegativeMin $negativeValue
        }
    }
    

    method init {} {
        my variable NEGATIVE_MAX POSITIVE_MAX INTEGER_ARRAY lastMin lastNegativeMin
        if {[expr {[expr {$lastMin < $POSITIVE_MAX}] || [expr {$lastNegativeMin < $NEGATIVE_MAX}]}]} {
            for {set index [jint [expr {$POSITIVE_MAX - 1}]]} {[expr {$index >= $lastMin}]} {jpostincr index -1} {
                $INTEGER_ARRAY set [jint [expr {$index + $NEGATIVE_MAX}]] $index
            }
            for {set index [jint [expr {$NEGATIVE_MAX - 1}]]} {[expr {$index >= $lastNegativeMin}]} {jpostincr index -1} {
                $INTEGER_ARRAY set $index [expr {-$index}]
            }
            my jset lastMin $POSITIVE_MAX
            my jset MIN $lastMin
            my jset lastNegativeMin $NEGATIVE_MAX
        }
    }
    
    constructor {} {
        my initDefaults_SmallIntegerSingletonFactory
        next
        my initFields_SmallIntegerSingletonFactory
        my initWithRange 23 0
    }
    

    method getAt {index} {
        return [[my jget INTEGER_ARRAY] get [jint [expr {$index + [my jget NEGATIVE_MAX]}]]]
    }
    

    method getAtNoThrow {index} {
        my variable NEGATIVE_MAX INTEGER_ARRAY
        if {[expr {[jint [expr {$index + $NEGATIVE_MAX}]] > [jint [expr {[$INTEGER_ARRAY length] - 1}]]}]} {
            return [$INTEGER_ARRAY get [jint [expr {[expr {-1}] + $NEGATIVE_MAX}]]]
        }
        return [$INTEGER_ARRAY get [jint [expr {$index + $NEGATIVE_MAX}]]]
    }
    

    method createInstance {index} {
        set integer [my getAt $index]
        if {[expr {$integer eq {}}]} {
            set integer $index
        }
        return $integer
    }
    

    method getString {index} {
        my variable STRING_ARRAY
        set i [jint [expr {$index + [my jget NEGATIVE_MAX]}]]
        if {[expr {[$STRING_ARRAY get $i] eq {}}]} {
            $STRING_ARRAY set $i [jstr [[my jget INTEGER_ARRAY] get $i]]
        }
        return [$STRING_ARRAY get $i]
    }
}
jregisterclass {org.allbinary.logic.math.SmallIntegerSingletonFactory} ::SmallIntegerSingletonFactory

namespace eval ::SmallIntegerSingletonFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SmallIntegerSingletonFactory new]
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
        return [::SmallIntegerSingletonFactory::staticGet_instance]
    }
}


