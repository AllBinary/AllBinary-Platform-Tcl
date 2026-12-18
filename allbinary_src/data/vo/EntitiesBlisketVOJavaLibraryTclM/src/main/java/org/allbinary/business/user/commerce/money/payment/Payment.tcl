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
# package org.allbinary.business.user.commerce.money.payment

if {[info object isa class ::Payment]} {
    oo::define ::Payment superclass ::JObject
} else {
oo::class create ::Payment {
    superclass ::JObject
}
}

oo::define ::Payment {
    method initDefaults_Payment {} {
        my variable name expiration encryption number id type tenderType transactionType aba account accountType authorizationCode checkNumber checkType driversLicense magneticInkCheckReader isDefault
        set name {}
        set expiration {}
        set encryption {}
        set number {}
        set id {}
        set type {}
        set tenderType {}
        set transactionType {}
        set aba {}
        set account {}
        set accountType {}
        set authorizationCode {}
        set checkNumber {}
        set checkType {}
        set driversLicense {}
        set magneticInkCheckReader {}
        set isDefault false
    }
    method initFields_Payment {} {
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        my jset isDefault false
        return
    }
    
    constructor {args} {
        my initDefaults_Payment
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs payment
                lappend jctorCalls [list jctor_Payment_1 {*}$jctorArgs]
                next 
                my initFields_Payment
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {ServletRequest}]} {
                lassign $jctorArgs request
                lappend jctorCalls [list jctor_Payment_2 {*}$jctorArgs]
                next 
                my initFields_Payment
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_Payment_3 {*}$jctorArgs]
                next 
                my initFields_Payment
                break
            }
            ::error "No matching Payment constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_Payment_1 {payment} {
        my jset name [$payment get [::PaymentData::staticGet_NAME]]
        my jset type [$payment get [::PaymentData::staticGet_TYPE]]
        my jset expiration [$payment get [::PaymentData::staticGet_EXPIRATION]]
        my jset encryption [$payment get [[::EntryData::getInstance] jget ENCRYPTION]]
        my jset number [[::SuperCrypt new [junbox [my jget encryption] intValue]] decrypt [$payment get [::PaymentData::staticGet_NUMBER]]]
        my jset id [$payment get [::PaymentData::staticGet_ID]]
        set def [$payment get [[::EntryData::getInstance] jget DEFAULT]]
        if {[expr {[expr {$def ne {}}] && [expr {[jcompareto $def [[::EntryData::getInstance] jget DEFAULT]] == 0}]}]} {
            my jset isDefault true
        } else {
            my jset isDefault false
        }
        my jset tenderType [$payment get [::PaymentData::staticGet_TENDERTYPE]]
        my jset transactionType [$payment get [::PaymentData::staticGet_TRANSACTIONTYPE]]
        my jset aba [$payment get [::PaymentData::staticGet_ABA]]
        my jset account [$payment get [::PaymentData::staticGet_ACCOUNT]]
        my jset accountType [$payment get [::PaymentData::staticGet_ACCOUNTTYPE]]
        my jset authorizationCode [$payment get [::PaymentData::staticGet_AUTHORIZATIONCODE]]
        my jset checkNumber [$payment get [::PaymentData::staticGet_CHECKNUMBER]]
        my jset checkType [$payment get [::PaymentData::staticGet_CHECKTYPE]]
        my jset driversLicense [$payment get [::PaymentData::staticGet_DRIVERSLICENSE]]
        my jset magneticInkCheckReader [$payment get [::PaymentData::staticGet_MAGNETICINKCHECKREADER]]
    }
    
    method jctor_Payment_2 {request} {
        my jset name [$request getParameter [::PaymentData::staticGet_NAME]]
        my jset type [$request getParameter [::PaymentData::staticGet_TYPE]]
        my jset expiration [$request getParameter [::PaymentData::staticGet_EXPIRATION]]
        my jset number [$request getParameter [::PaymentData::staticGet_NUMBER]]
        my jset tenderType [$request getParameter [::PaymentData::staticGet_TENDERTYPE]]
        my jset transactionType [$request getParameter [::PaymentData::staticGet_TRANSACTIONTYPE]]
        my jset aba [$request getParameter [::PaymentData::staticGet_ABA]]
        my jset account [$request getParameter [::PaymentData::staticGet_ACCOUNT]]
        my jset accountType [$request getParameter [::PaymentData::staticGet_ACCOUNTTYPE]]
        my jset authorizationCode [$request getParameter [::PaymentData::staticGet_AUTHORIZATIONCODE]]
        my jset checkNumber [$request getParameter [::PaymentData::staticGet_CHECKNUMBER]]
        my jset checkType [$request getParameter [::PaymentData::staticGet_CHECKTYPE]]
        my jset driversLicense [$request getParameter [::PaymentData::staticGet_DRIVERSLICENSE]]
        my jset magneticInkCheckReader [$request getParameter [::PaymentData::staticGet_MAGNETICINKCHECKREADER]]
    }
    
    method jctor_Payment_3 {} {
    }
    

    method isValid {} {
        my variable name expiration number type
        set stringUtil [::StringUtil::getInstance]
        set aFalse false
        if {[expr {[expr {$name eq {}}] || [expr {[jcompareto $name [$stringUtil jget EMPTY_STRING]] == 0}]}]} {
            return $aFalse
        }
        if {[expr {[expr {$type eq {}}] || [expr {[jcompareto $type [$stringUtil jget EMPTY_STRING]] == 0}]}]} {
            return $aFalse
        }
        if {[expr {[expr {$expiration eq {}}] || [expr {[jcompareto $expiration [$stringUtil jget EMPTY_STRING]] == 0}]}]} {
            return $aFalse
        }
        if {[expr {[expr {$number eq {}}] || [expr {[jcompareto $number [$stringUtil jget EMPTY_STRING]] == 0}]}]} {
            return $aFalse
        }
        if {[expr {[string length $number] > [::CreditCardType::staticGet_MAXLEN]}]} {
            return $aFalse
        }
        return true
    }
    

    method setTenderType {value} {
        my jset tenderType $value
    }
    

    method setTransactionType {value} {
        my jset transactionType $value
    }
    

    method setAuthorizationCode {value} {
        my jset authorizationCode $value
    }
    

    method setCheckType {value} {
        my jset checkType $value
    }
    

    method setCheckNumber {value} {
        my jset checkNumber $value
    }
    

    method setDriversLicense {value} {
        my jset driversLicense $value
    }
    

    method setMagneticInkCheckReader {value} {
        my jset magneticInkCheckReader $value
    }
    

    method setAba {value} {
        my jset aba $value
    }
    

    method setAccountType {value} {
        my jset accountType $value
    }
    

    method setName {value} {
        my jset name $value
    }
    

    method setType {value} {
        my jset type $value
    }
    

    method setExpiration {value} {
        my jset expiration $value
    }
    

    method setNumber {value} {
        my jset number $value
    }
    

    method getId {} {
        return [my jget id]
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getType {} {
        return [my jget type]
    }
    

    method getExpiration {} {
        return [my jget expiration]
    }
    

    method getEncryption {} {
        return [my jget encryption]
    }
    

    method getNumber {} {
        return [my jget number]
    }
    

    method getTenderType {} {
        return [my jget tenderType]
    }
    

    method getTransactionType {} {
        return [my jget transactionType]
    }
    

    method getAba {} {
        return [my jget aba]
    }
    

    method getAccount {} {
        return [my jget account]
    }
    

    method getAccountType {} {
        return [my jget accountType]
    }
    

    method getAuthorizationCode {} {
        return [my jget authorizationCode]
    }
    

    method getCheckNumber {} {
        return [my jget checkNumber]
    }
    

    method getCheckType {} {
        return [my jget checkType]
    }
    

    method getDriversLicense {} {
        return [my jget driversLicense]
    }
    

    method getMagneticInkCheckReader {} {
        return [my jget magneticInkCheckReader]
    }
    

    method getLastFour {} {
        my variable number
        if {[expr {[expr {[string length $number] > [::PaymentData::staticGet_MIN]}] && [expr {[string length $number] <= [::PaymentData::staticGet_MAX]}]}]} {
            return [jsubstring $number [jint [expr {[string length $number] - 4}]]]
        } else {
            return "Invalid #"
        }
    }
    

    method isDefault {} {
        return [my jget isDefault]
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::PaymentData::staticGet_NAME] [my jget name]
        $hashMap put [::PaymentData::staticGet_TYPE] [my jget type]
        $hashMap put [::PaymentData::staticGet_EXPIRATION] [my jget expiration]
        $hashMap put [::PaymentData::staticGet_NUMBER] [my getLastFour]
        $hashMap put [::PaymentData::staticGet_TENDERTYPE] [my jget tenderType]
        $hashMap put [::PaymentData::staticGet_TRANSACTIONTYPE] [my jget transactionType]
        $hashMap put [::PaymentData::staticGet_ABA] [my jget aba]
        $hashMap put [::PaymentData::staticGet_ACCOUNT] [my jget account]
        $hashMap put [::PaymentData::staticGet_ACCOUNTTYPE] [my jget accountType]
        $hashMap put [::PaymentData::staticGet_AUTHORIZATIONCODE] [my jget authorizationCode]
        $hashMap put [::PaymentData::staticGet_CHECKNUMBER] [my jget checkNumber]
        $hashMap put [::PaymentData::staticGet_DRIVERSLICENSE] [my jget driversLicense]
        $hashMap put [::PaymentData::staticGet_MAGNETICINKCHECKREADER] [my jget magneticInkCheckReader]
        if {[my jget isDefault]} {
            $hashMap put [[::EntryData::getInstance] jget DEFAULT] [[::EntryData::getInstance] jget DEFAULT]
        } else {
            $hashMap put [[::EntryData::getInstance] jget DEFAULT] [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
        return $hashMap
    }
    

    method toXmlNode {document} {
        set hashMap [my toHashMap]
        set node [::ModDomHelper::createNameValueNodes $document [::PaymentData::staticGet_PAYMENT] $hashMap]
        return $node
    }
    

    method toXmlDoc {} {
        return {}
    }
    

    method view {} {
        return {}
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method validationInfo {} {
        return {}
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.Payment} ::Payment {::PaymentInterface ::DomNodeInterface}

namespace eval ::Payment {
}


