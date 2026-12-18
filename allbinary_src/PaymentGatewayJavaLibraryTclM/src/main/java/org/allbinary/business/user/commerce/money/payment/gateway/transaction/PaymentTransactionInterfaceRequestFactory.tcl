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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

if {[info object isa class ::PaymentTransactionInterfaceRequestFactory]} {
    oo::define ::PaymentTransactionInterfaceRequestFactory superclass ::JObject
} else {
oo::class create ::PaymentTransactionInterfaceRequestFactory {
    superclass ::JObject
}
}

oo::define ::PaymentTransactionInterfaceRequestFactory {
    method initDefaults_PaymentTransactionInterfaceRequestFactory {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_PaymentTransactionInterfaceRequestFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_PaymentTransactionInterfaceRequestFactory
        next
        my initFields_PaymentTransactionInterfaceRequestFactory
    }
    

    method getInstance {transformInfoInterface} {
        my variable logUtil
        try {
            set httpTransformInfoInterface $transformInfoInterface
            set pageContext [$httpTransformInfoInterface getPageContext]
            set httpServletRequest [$pageContext getRequest]
            set command [$httpServletRequest getParameter [::GLOBALS2::staticGet_ADMINCOMMAND]]
            if {[expr {[expr {$command ne {}}] && [expr {[jcompareto $command [::GLOBALS2::staticGet_AUTHORIZEFORMEVALBODYONERROR]] == 0}]}]} {
                return [my generateFromTestData $transformInfoInterface]
            } else {
                set propertiesHashMap [$httpTransformInfoInterface getPropertiesHashMap]
                set weblisketSession [::WeblisketSession new $propertiesHashMap $pageContext]
                set storeFrontInterface [::StoreFrontFactory::getInstance [$weblisketSession getStoreName]]
                set order [$weblisketSession getOrder]
                set orderId [$order getId]
                set orderHistoryEntityInterface [::OrderHistoryEntityFactory::getInstance]
                set orderReview [$orderHistoryEntityInterface getOrder $orderId]
                set orderPaymentInfo [$orderReview getPaymentInfo]
                $orderPaymentInfo setTransactionType [jstr [[::TransactionTypeFactory::getInstance] jget SALE]]
                $orderPaymentInfo setTenderType [jstr [[::TenderTypeFactory::getInstance] jget CREDITCARD]]
                $orderReview setPaymentInfo $orderPaymentInfo
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENT]]} {
                    $logUtil putF [$orderReview getId] [self] "getPaymentTransactionInterface()"
                }
                set paymentTransactionInterface [[::PaymentTransactionInterfaceFactory::getInstance] getInstance $orderReview]
                return $paymentTransactionInterface
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENTERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "getPaymentTransactionInterface()" $e
            }
            ::error $e
        }
    }
    

    method generateFromTestData {transformInfoInterface} {
        try {
            set httpTransformInfoInterface $transformInfoInterface
            set propertiesHashMap [$httpTransformInfoInterface getPropertiesHashMap]
            set pageContext [$httpTransformInfoInterface getPageContext]
            set weblisketSession [::WeblisketSession new $propertiesHashMap $pageContext]
            set storeFrontInterface [::StoreFrontFactory::getInstance [$weblisketSession getStoreName]]
            set httpServletRequest [$pageContext getRequest]
            set gatewayName [$weblisketSession getPaymentMethod]
            if {[[::StringValidationUtil::getInstance] isEmpty $gatewayName]} {
                set gatewayName [$httpServletRequest getParameter [jstr [::PaymentGatewayData::staticGet_NAME]]]
            }
            set transactionType [$httpServletRequest getParameter [::PaymentData::staticGet_TRANSACTIONTYPE]]
            set tenderType [$httpServletRequest getParameter [::PaymentData::staticGet_TENDERTYPE]]
            set payment [::Payment new]
            $payment setTransactionType $transactionType
            $payment setTenderType $tenderType
            set orderReview [::OrderHistory new [::Basket new]]
            $orderReview setStoreName [$storeFrontInterface getName]
            $orderReview setPaymentMethod $gatewayName
            $orderReview setUserName "testing"
            set orderId [$httpServletRequest getParameter "orderNumber"]
            if {[expr {[expr {$orderId eq {}}] || [expr {[jcompareto $orderId [[::StringUtil::getInstance] jget EMPTY_STRING]] == 0}]}]} {
                set orderId [[::OrderIdGenerator new] getNext]
                $orderReview setId $orderId
                set account [$httpServletRequest getParameter "account"]
                set expirationDate [$httpServletRequest getParameter "expirationDate"]
                set checkNumber [$httpServletRequest getParameter "checkNumber"]
                set driversLicense [$httpServletRequest getParameter "driversLicense"]
                set magneticInkCheckReader [$httpServletRequest getParameter "magneticInkCheckReader"]
                set aba [$httpServletRequest getParameter "aba"]
                set accountType [$httpServletRequest getParameter "accountType"]
                set name [$httpServletRequest getParameter "name"]
                $payment setName $name
                $payment setNumber $account
                $payment setExpiration $expirationDate
                $payment setCheckNumber $checkNumber
                $payment setDriversLicense $driversLicense
                $payment setMagneticInkCheckReader $magneticInkCheckReader
                $payment setAba $aba
                $payment setAccountType $accountType
                set street [$httpServletRequest getParameter "street"]
                set city [$httpServletRequest getParameter "city"]
                set state [$httpServletRequest getParameter "state"]
                set zip [$httpServletRequest getParameter "zip"]
                set streetAddress [::StreetAddress new]
                $streetAddress setName $name
                $streetAddress setStreet $street
                $streetAddress setCity $city
                $streetAddress setState $state
                $streetAddress setCode $zip
                set email [$httpServletRequest getParameter "email"]
                set amount [$httpServletRequest getParameter "amount"]
                $orderReview setTotal [::Money new $amount]
                $orderReview setBillingAddress $streetAddress
            } else {
                $orderReview setId $orderId
            }
            $orderReview setPaymentInfo $payment
            set paymentTransactionInterface [[::PaymentTransactionInterfaceFactory::getInstance] getInstance $orderReview]
            return $paymentTransactionInterface
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENTERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "generatePaymentTransactionInterfaceFromTestData()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceRequestFactory} ::PaymentTransactionInterfaceRequestFactory

namespace eval ::PaymentTransactionInterfaceRequestFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PaymentTransactionInterfaceRequestFactory new]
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
        return [::PaymentTransactionInterfaceRequestFactory::staticGet_instance]
    }
}


