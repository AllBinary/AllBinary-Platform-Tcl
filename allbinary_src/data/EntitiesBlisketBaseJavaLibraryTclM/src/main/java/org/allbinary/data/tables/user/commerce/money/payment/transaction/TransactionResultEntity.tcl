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

if {[info object isa class ::TransactionResultEntity]} {
    oo::define ::TransactionResultEntity superclass ::AbSqlBean
} else {
oo::class create ::TransactionResultEntity {
    superclass ::AbSqlBean
}
}

oo::define ::TransactionResultEntity {
    method initDefaults_TransactionResultEntity {} {
        my variable logUtil tableName
        set logUtil {}
        set tableName {}
    }
    method initFields_TransactionResultEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "vresults"
        return
    }
    
    constructor {} {
        my initDefaults_TransactionResultEntity
        next [::UserDbInitInfo new]
        my initFields_TransactionResultEntity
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
            lassign $args userName orderNumber transactionResultInterface
        my variable logUtil
        try {
            set values [::BasicArrayListD new]
            $values add $orderNumber
            $values add $userName
            $values addAllList [$transactionResultInterface getValues]
            set calendar [::Calendar::getInstance]
            set time [jstr [$calendar getTimeInMillis]]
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
    

    method getTransactionResultInterface {orderNumber} {
        my variable logUtil
        try {
            set resultHashMap [[::StdUtil::getInstance] createHashMap]
            set updateKeyAndValue [[::StdUtil::getInstance] createHashMap]
            $updateKeyAndValue put [::OrderData::staticGet_ID] $orderNumber
            set resultHashMap [my [jsupermethod [self class] getRow] $updateKeyAndValue]
            if {[expr {$resultHashMap ne {}}]} {
                set transactionResult [::TransactionResult new $resultHashMap]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "getTransactionResultInterface"
                }
                return $transactionResult
            } else {
                return {}
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "getTransactionResultInterface" $e
            }
            return {}
        }
    }
    

    method createTableStatement {} {
        set paymentTransactionKeysFactory [::PaymentTransactionKeysFactory::getInstance]
        set stringBuffer [::StringMaker new]
        [[[[[[$stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]] append [my jget tableName]] append [[my jget sqlStrings] jget START]] append [::OrderData::staticGet_ID]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::UserData::staticGet_USERNAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        [[[$stringBuffer append [jstr [$paymentTransactionKeysFactory jget RESULT]]] append [[my jget sqlTypeStrings] jget MAX_INT_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget PNREF]]] append [[my jget sqlTypeStrings] jget TWELVE_CHAR_COLUMN_NOT_NULL]
        [[[[[$stringBuffer append [jstr [$paymentTransactionKeysFactory jget RESPMSG]]] append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget AUTHCODE]]] append [[my jget sqlTypeStrings] jget SIX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget AVSADDR]]] append [[my jget sqlTypeStrings] jget ONE_CHAR_COLUMN_NOT_NULL]
        [[[[[$stringBuffer append [jstr [$paymentTransactionKeysFactory jget AVSZIP]]] append [[my jget sqlTypeStrings] jget ONE_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget ORIGRESULT]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget STATUS]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        [$stringBuffer append [jstr [$paymentTransactionKeysFactory jget FRAUDCODE]]] append [[my jget sqlTypeStrings] jget TWO_INT_NOT_NULL]
        [$stringBuffer append [jstr [$paymentTransactionKeysFactory jget FRAUDMSG]]] append [[my jget sqlTypeStrings] jget MAX_INT_NOT_NULL]
        [$stringBuffer append [jstr [$paymentTransactionKeysFactory jget ERRCODE]]] append [[my jget sqlTypeStrings] jget MAX_INT_NOT_NULL]
        [$stringBuffer append [jstr [$paymentTransactionKeysFactory jget SCORE]]] append [[my jget sqlTypeStrings] jget THREE_INT_NOT_NULL]
        [[[[$stringBuffer append [jstr [$paymentTransactionKeysFactory jget REASON1]]] append [[my jget sqlTypeStrings] jget FOUR_INT_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget REASON2]]] append [[my jget sqlTypeStrings] jget FOUR_INT_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget REASON3]]
        [[[[[[[[[[[[[[[[[[[[[$stringBuffer append [[my jget sqlTypeStrings] jget FOUR_INT_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget EXCEPTION1]]] append [[my jget sqlTypeStrings] jget FOUR_INT_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget EXCEPTION2]]] append [[my jget sqlTypeStrings] jget FOUR_INT_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget EXCEPTION3]]] append [[my jget sqlTypeStrings] jget FOUR_INT_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget EXCEPTION4]]] append [[my jget sqlTypeStrings] jget FOUR_INT_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget EXCEPTION5]]] append [[my jget sqlTypeStrings] jget FOUR_INT_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget EXCEPTION6]]] append [[my jget sqlTypeStrings] jget FOUR_INT_NOT_NULL]] append [jstr [$paymentTransactionKeysFactory jget EXCEPTION7]]] append [[my jget sqlTypeStrings] jget FOUR_INT_NOT_NULL]] append [[::EntryData::getInstance] jget LASTMODIFIED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[::EntryData::getInstance] jget TIMECREATED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[my jget sqlStrings] jget PRIMARY_KEY]] append [::OrderData::staticGet_ID]] append [[my jget sqlStrings] jget END]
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
jregisterclass {org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntity} ::TransactionResultEntity {::TransactionResultEntityInterface}

namespace eval ::TransactionResultEntity {
}


