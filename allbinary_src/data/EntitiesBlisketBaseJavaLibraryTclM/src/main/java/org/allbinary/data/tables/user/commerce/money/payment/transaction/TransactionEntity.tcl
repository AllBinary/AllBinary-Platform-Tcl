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
# package org.allbinary.data.tables.user.commerce.money.payment.transaction
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::TransactionEntity]} {
    oo::define ::TransactionEntity superclass ::AbSqlBean
} else {
oo::class create ::TransactionEntity {
    superclass ::AbSqlBean
}
}

oo::define ::TransactionEntity {
    method initDefaults_TransactionEntity {} {
        my variable logUtil tableName
        set logUtil {}
        set tableName {}
    }
    method initFields_TransactionEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "vtrans"
        return
    }
    
    constructor {} {
        my initDefaults_TransactionEntity
        next [::UserDbInitInfo new]
        my initFields_TransactionEntity
        my setTableName [my jget tableName]
    }
    
    method remove {args} {
        if {[llength $args] == 2} {
            lassign $args userName orderNumber
        my variable logUtil
        try {
            set whereHashMap [[::StdUtil::getInstance] createHashMap]
            $whereHashMap put [::OrderData::staticGet_ID] $orderNumber
            $whereHashMap put [::UserData::staticGet_USERNAME] $userName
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
        if {[llength $args] == 3} {
            lassign $args userName orderNumber paymentTransactionInterface
        my variable logUtil
        try {
            set values [::BasicArrayListD new]
            $values add $orderNumber
            $values add $userName
            $values addAllList [$paymentTransactionInterface toVector]
            set calendar [::Calendar::getInstance]
            set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
            $values add $time
            $values add $time
            my [jsupermethod [self class] insert] $values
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
        set paymentTransactionKeysFactory [::PaymentTransactionKeysFactory::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]
        $stringBuffer append [my jget tableName]
        $stringBuffer append [[my jget sqlStrings] jget START]
        [[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[$stringBuffer append [::OrderData::staticGet_ID]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::UserData::staticGet_USERNAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget TRXTYPE]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget TENDER]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget ACCT]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget EXPDATE]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget AMT]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget AUTHCODE]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget MICR]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget CHECKNUM]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget NAME]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget STREET]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget CITY]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget STATE]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget ZIP]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget DL]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget EMAIL]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget COMMENT1]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget COMMENT2]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget ORIGID]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget PONUM]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget DESC]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget DESC1TO4]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget INVNUM]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget SHIPTOZIP]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget SWIPE]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget TAXAMT]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget COMMCARD]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget DUTYAMT]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget FREIGHTAMT]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget ORDERDATE]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget TAXEXEMPT]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget COUNTRYCODE]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget CUSTCODE]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget CVV2]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget ABA]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget ACCTTYPE]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget DISCOUNT]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget FIRSTNAME]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget LASTNAME]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget SHIPFROMZIP]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget PRENOTE]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget CHKTYPE]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget DOB]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget PHONENUM]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget SS]]] append " VARCHAR(30) NOT NULL,"] append [jstr [$paymentTransactionKeysFactory jget COMPANYNAME]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget COUNTRY]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget SHIPTOCITY]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget SHIPTOFIRSTNAME]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget SHIPTOLASTNAME]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget SHIPTOSTATE]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget SHIPTOSTREET]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget SPECIAL1]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget SPECIAL2]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget SPECIAL3]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [[::EntryData::getInstance] jget LASTMODIFIED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[::EntryData::getInstance] jget TIMECREATED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[my jget sqlStrings] jget PRIMARY_KEY]] append [::OrderData::staticGet_ID]] append [[my jget sqlStrings] jget END]
        return [jstr $stringBuffer]
    }
    
    method createTable {args} {
        if {[llength $args] == 0} {
        return [my [jsupermethod [self class] createTable] [my createTableStatement]]
            return
        }
        return [next {*}$args]
    }
    

    method dropTable {} {
        return [my [jsupermethod [self class] dropTable]]
    }
}
jregisterclass {org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntity} ::TransactionEntity {::TransactionEntityInterface}

namespace eval ::TransactionEntity {
}


