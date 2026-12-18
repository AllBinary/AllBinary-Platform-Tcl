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
# package org.allbinary.business.user.commerce.money

if {[info object isa class ::Money]} {
    oo::define ::Money superclass ::JObject
} else {
oo::class create ::Money {
    superclass ::JObject
}
}

oo::define ::Money {
    method initDefaults_Money {} {
        my variable units DEFAULT_CURRENCY
        set units {}
        set DEFAULT_CURRENCY {}
    }
    method initFields_Money {} {
        
        my jset DEFAULT_CURRENCY "USD"
        return
    }
    
    constructor {args} {
        my initDefaults_Money
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Money}]} {
                lassign $jctorArgs money
                lappend jctorCalls [list jctor_Money_1 {*}$jctorArgs]
                next 
                my initFields_Money
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_Money_2 {*}$jctorArgs]
                next 
                my initFields_Money
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {String}]} {
                lassign $jctorArgs usDollarStr
                lappend jctorCalls [list jctor_Money_3 {*}$jctorArgs]
                next 
                my initFields_Money
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {LONG}]} {
                lassign $jctorArgs units
                lappend jctorCalls [list jctor_Money_4 {*}$jctorArgs]
                next 
                my initFields_Money
                break
            }
            ::error "No matching Money constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_Money_1 {money} {
        my jset units [$money getUnits]
    }
    
    method jctor_Money_2 {} {
        my jset units 0
    }
    
    method jctor_Money_3 {usDollarStr} {
        if {[expr {[expr {$usDollarStr ne {}}] && [[::StringValidationUtil::getInstance] isNumber $usDollarStr]}]} {
            my jset units [my convertUsdToUnits $usDollarStr]
        }
    }
    
    method jctor_Money_4 {units} {
        my jset units $units
    }
    

    method isValid {} {
        my variable units
        if {[expr {[expr {[expr {$units ne {}}] && [expr {[junbox $units longValue] > 0}]}] && [expr {[junbox $units longValue] < [::Long::staticGet_MAX_VALUE]}]}]} {
            return true
        } else {
            return false
        }
    }
    
    method add {args} {
        if {[llength $args] == 1 && [joverload $args {Money}]} {
            lassign $args moreMoney
        my add [jstr $moreMoney]
            return
        }
        if {[llength $args] == 1 && [joverload $args {String}]} {
            lassign $args usDollarStr
        my variable units
        my jset units [jlong [expr {[junbox $units longValue] + [my convertUsdToUnits $usDollarStr]}]]
            return
        }
        return [next {*}$args]
    }
    
    

    method subtract {usDollarStr} {
        my variable units
        my jset units [jlong [expr {[junbox $units longValue] - [my convertUsdToUnits $usDollarStr]}]]
    }
    
    method multiply {args} {
        if {[llength $args] == 1 && [joverload $args {Float}]} {
            lassign $args multiplier
        my variable units
        my jset units [junbox [expr {[expr {double([junbox $units longValue])}] * [junbox $multiplier floatValue]}] longValue]
            return
        }
        if {[llength $args] == 1 && [joverload $args {INT}]} {
            lassign $args multiplier
        my variable units
        my jset units [jlong [expr {[junbox $units longValue] * $multiplier}]]
            return
        }
        return [next {*}$args]
    }
    
    

    method convertUnitsTo {currency} {
        my variable units
        set stringBuffer [::StringMaker new]
        if {[expr {[jcompareto $currency [my jget DEFAULT_CURRENCY]] == 0}]} {
            set dollar [jdiv [junbox $units longValue] 100]
            set cents [jlong [expr {[junbox $units longValue] - [jlong [expr {$dollar * 100}]]}]]
            $stringBuffer append [jstr $dollar]
            $stringBuffer append [[::AbPathData::getInstance] jget EXTENSION_SEP]
            if {[expr {$cents < 10}]} {
                $stringBuffer append [[::CommonPhoneStrings::getInstance] jget ZERO]
            }
            $stringBuffer append [jstr $cents]
        }
        return [jstr $stringBuffer]
    }
    

    method convertUsdToUnits {usDollarStr} {
        set localUnit 0
        set index [jstringfind $usDollarStr [[::AbPathData::getInstance] jget EXTENSION_SEP] first]
        set stringUtil [::StringUtil::getInstance]
        set dollarStr [$stringUtil jget EMPTY_STRING]
        set centsStr [$stringUtil jget EMPTY_STRING]
        if {[expr {$index < 1}]} {
            set dollarStr [jstringfrom $usDollarStr]
            set centsStr "00"
        } else {
            set dollarStr [jstringfrom [jsubstring $usDollarStr 0 $index]]
            set centsStr [jstringfrom [jsubstring $usDollarStr [jint [expr {$index + 1}]]]]
        }
        set localUnit [junbox [jlong [expr {[junbox $dollarStr longValue] * 100}]] longValue]
        set localUnit [jlong [expr {$localUnit + [junbox $centsStr longValue]}]]
        return $localUnit
    }
    

    method getUnits {} {
        return [junbox [my jget units] longValue]
    }
    

    method getUnitsLong {} {
        return [my jget units]
    }
    

    method toString {} {
        return [jstringfrom [my convertUnitsTo [my jget DEFAULT_CURRENCY]]]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.Money} ::Money

namespace eval ::Money {
}


