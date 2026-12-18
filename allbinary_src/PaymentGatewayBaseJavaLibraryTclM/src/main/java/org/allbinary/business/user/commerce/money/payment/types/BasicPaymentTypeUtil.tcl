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
# package org.allbinary.business.user.commerce.money.payment.types

if {[info object isa class ::BasicPaymentTypeUtil]} {
    oo::define ::BasicPaymentTypeUtil superclass ::JObject
} else {
oo::class create ::BasicPaymentTypeUtil {
    superclass ::JObject
}
}

oo::define ::BasicPaymentTypeUtil {
    method initDefaults_BasicPaymentTypeUtil {} {
        my variable paymentTypeVector
        set paymentTypeVector {}
    }
    method initFields_BasicPaymentTypeUtil {} {
        my jset paymentTypeVector [::BasicArrayListD new]
        return
    }
    
    
    
    constructor {} {
        my initDefaults_BasicPaymentTypeUtil
        next
        my initFields_BasicPaymentTypeUtil
    }
    

    method add {paymentType} {
        [my jget paymentTypeVector] add $paymentType
    }
    

    method get {paymentTypeString} {
        my variable paymentTypeVector
        set size [$paymentTypeVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set paymentType [$paymentTypeVector get $i]
            if {[expr {[[$paymentType getName] compareTo $paymentTypeString] == 0}]} {
                return $paymentType
            }
        }
        ::error [jexception Exception [string cat "Unknown PaymentType: " $paymentTypeString]]
    }
    

    method isContain {paymentType} {
        return [[my jget paymentTypeVector] contains $paymentType]
    }
    

    method difference {a_PaymentTypeVector} {
        my variable paymentTypeVector
        set diff [::BasicArrayListD new]
        set size [$paymentTypeVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set paymentType [$paymentTypeVector get $i]
            if {[expr {![$a_PaymentTypeVector contains $paymentType]}]} {
                $diff add $paymentType
            }
        }
        return $diff
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil} ::BasicPaymentTypeUtil

namespace eval ::BasicPaymentTypeUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        jclinit
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BasicPaymentTypeUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        jclinit
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    variable jclinitDone 0
    proc jclinit {} {
        variable jclinitDone
        if {$jclinitDone} {return}
        set jclinitDone 1
        # Java static initializer
        return
    }
    proc getInstance {} {
        return [::BasicPaymentTypeUtil::staticGet_instance]
    }
}


