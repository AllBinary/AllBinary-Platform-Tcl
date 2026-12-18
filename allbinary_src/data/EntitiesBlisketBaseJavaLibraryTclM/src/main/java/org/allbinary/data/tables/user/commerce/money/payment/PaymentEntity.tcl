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
# package org.allbinary.data.tables.user.commerce.money.payment
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::PaymentEntity]} {
    oo::define ::PaymentEntity superclass ::AbSqlBean
} else {
oo::class create ::PaymentEntity {
    superclass ::AbSqlBean
}
}

oo::define ::PaymentEntity {
    method initDefaults_PaymentEntity {} {
        my variable logUtil tableName
        set logUtil {}
        set tableName {}
    }
    method initFields_PaymentEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "payment"
        return
    }
    
    constructor {} {
        my initDefaults_PaymentEntity
        next [::UserDbInitInfo new]
        my initFields_PaymentEntity
        my setTableName [my jget tableName]
    }
    

    method getLastId {userName} {
        return [my [jsupermethod [self class] getLargestIntegerInColumnWhere] [::PaymentData::staticGet_ID] [::UserData::staticGet_USERNAME] $userName]
    }
    

    method setDefault {userName index} {
        my variable logUtil
        try {
            set updateKeyAndValue [[::StdUtil::getInstance] createHashMap]
            set whereKeyAndValue [[::StdUtil::getInstance] createHashMap]
            $whereKeyAndValue put [::UserData::staticGet_USERNAME] $userName
            set paymentInterface [my getDefault $userName]
            if {[expr {$paymentInterface ne {}}]} {
                $updateKeyAndValue put [[::EntryData::getInstance] jget DEFAULT] [[::StringUtil::getInstance] jget EMPTY_STRING]
                $whereKeyAndValue put [::PaymentData::staticGet_ID] [$paymentInterface getId]
                my [jsupermethod [self class] updateWhere] $whereKeyAndValue $updateKeyAndValue
            }
            $updateKeyAndValue put [[::EntryData::getInstance] jget DEFAULT] [[::EntryData::getInstance] jget DEFAULT]
            $whereKeyAndValue put [::PaymentData::staticGet_ID] [jstr $index]
            my [jsupermethod [self class] updateWhere] $whereKeyAndValue $updateKeyAndValue
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "setDefault"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "setDefault" $e
            }
        }
    }
    
    method get {args} {
        if {[llength $args] == 1} {
            lassign $args userName
        try {
            set paymentVector [::BasicArrayListD new]
            set keyAndValue [[::StdUtil::getInstance] createHashMap]
            $keyAndValue put [::UserData::staticGet_USERNAME] $userName
            set paymentList [my [jsupermethod [self class] getRows] $keyAndValue]
            set size [$paymentList size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set paymentHashMap [$paymentList get $index]
                set payment [::Payment new $paymentHashMap]
                if {[expr {$payment ne {}}]} {
                    $paymentVector add $payment
                }
            }
            return $paymentVector
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] [[my jget commonStrings] jget GET] $e
            }
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    

    method getDefault {userName} {
        my variable logUtil
        try {
            set paymentHashMap [[::StdUtil::getInstance] createHashMap]
            set updateKeyAndValue [[::StdUtil::getInstance] createHashMap]
            $updateKeyAndValue put [[::EntryData::getInstance] jget DEFAULT] [[::EntryData::getInstance] jget DEFAULT]
            $updateKeyAndValue put [::UserData::staticGet_USERNAME] $userName
            set paymentHashMap [my [jsupermethod [self class] getRow] $updateKeyAndValue]
            if {[expr {$paymentHashMap ne {}}]} {
                set payment [::Payment new $paymentHashMap]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "getDefault"
                }
                return $payment
            } else {
                return {}
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "getDefault" $e
            }
            return {}
        }
    }
    
    method remove {args} {
        if {[llength $args] == 2} {
            lassign $args userName index
        my variable logUtil
        try {
            set whereHashMap [[::StdUtil::getInstance] createHashMap]
            $whereHashMap put [::UserData::staticGet_USERNAME] $userName
            $whereHashMap put [::PaymentData::staticGet_ID] [jstr $index]
            my [jsupermethod [self class] deleteWhere] $whereHashMap
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "remove"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "remove" $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    method add {args} {
        if {[llength $args] == 2} {
            lassign $args userName paymentInterface
        my variable logUtil
        try {
            set vector [::BasicArrayListD new]
            $vector add [[::PaymentIdGenerator new] getNext]
            $vector add $userName
            $vector add [[::StringUtil::getInstance] jget EMPTY_STRING]
            $vector add [$paymentInterface getName]
            $vector add [$paymentInterface getType]
            $vector add [$paymentInterface getExpiration]
            set random [[::Random new] nextInt [::SuperCrypt::staticGet_KEYMAX]]
            $vector add [[::SuperCrypt new $random] encrypt [$paymentInterface getNumber]]
            $vector add [jstr $random]
            set calendar [::Calendar::getInstance]
            set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
            $vector add $time
            my [jsupermethod [self class] insert] $vector
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "add"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "add" $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method createTableStatement {} {
        set entryData [::EntryData::getInstance]
        set stringBuffer [::StringMaker new]
        [[[[[[[[[[[[[[[[[[[[[[[$stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]] append [my jget tableName]] append [[my jget sqlStrings] jget START]] append [::PaymentData::staticGet_ID]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL]] append [::UserData::staticGet_USERNAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [$entryData jget DEFAULT]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::PaymentData::staticGet_NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::PaymentData::staticGet_TYPE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::PaymentData::staticGet_EXPIRATION]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::PaymentData::staticGet_NUMBER]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [$entryData jget ENCRYPTION]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [$entryData jget TIMECREATED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[my jget sqlStrings] jget PRIMARY_KEY]] append [::PaymentData::staticGet_ID]] append [[my jget sqlStrings] jget END]
        return [jstr $stringBuffer]
    }
    
    method createTable {args} {
        if {[llength $args] == 0} {
        return [my [jsupermethod [self class] createTable] [my createTableStatement]]
            return
        }
        return [next {*}$args]
    }
    

    method drop {} {
        return [my [jsupermethod [self class] dropTable]]
    }
    

    method insert {values} {
        my [jsupermethod [self class] insert] $values
    }
    

    method dropTable {} {
        return [my [jsupermethod [self class] dropTable]]
    }
}
jregisterclass {org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity} ::PaymentEntity {::PaymentEntityInterface}

namespace eval ::PaymentEntity {
}


