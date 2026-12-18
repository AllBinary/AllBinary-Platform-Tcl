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
# package org.allbinary.data.tables.user.commerce.money.payment.gateway
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::PaymentGatewayEntity]} {
    oo::define ::PaymentGatewayEntity superclass ::AbSqlBean
} else {
oo::class create ::PaymentGatewayEntity {
    superclass ::AbSqlBean
}
}

oo::define ::PaymentGatewayEntity {
    method initDefaults_PaymentGatewayEntity {} {
        my variable logUtil tableName
        set logUtil {}
        set tableName {}
    }
    method initFields_PaymentGatewayEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "paymentgateways"
        return
    }
    
    constructor {} {
        my initDefaults_PaymentGatewayEntity
        next [::UserDbInitInfo new]
        my initFields_PaymentGatewayEntity
        my setTableName [my jget tableName]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget CONSTRUCTOR] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    
    method add {args} {
        if {[llength $args] == 1} {
            lassign $args paymentGatewayInterface
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget START] [self] "add"
            }
            set vector [::BasicArrayListD new]
            $vector add [[::PaymentGatewayIdGenerator new] getNext]
            $vector addAllList [[::PaymentGatewayEncryptedMapping new $paymentGatewayInterface] toVector]
            set calendar [::Calendar::getInstance]
            set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
            $vector add $time
            $vector add $time
            my [jsupermethod [self class] insert] $vector
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget END] [self] "add"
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
    
    method update {args} {
        if {[llength $args] == 1} {
            lassign $args paymentGatewayInterface
        my variable logUtil
        try {
            set calendar [::Calendar::getInstance]
            set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
            $paymentGatewayInterface setLastModified $time
            set whereKeyValuePairs [[::StdUtil::getInstance] createHashMap]
            $whereKeyValuePairs put [jstr [[::StoreFrontData::getInstance] jget NAME]] [$paymentGatewayInterface getStoreName]
            $whereKeyValuePairs put [jstr [::PaymentGatewayData::staticGet_NAME]] [$paymentGatewayInterface getName]
            if {[expr {[$whereKeyValuePairs get [[::EntryData::getInstance] jget TIMECREATED]] ne {}}]} {
                ::error [jexception Exception "Don't update TimeCreated for update"]
            }
            set updateHashMap [[::PaymentGatewayEncryptedMapping new $paymentGatewayInterface] toHashMap]
            my [jsupermethod [self class] updateWhere] $whereKeyValuePairs $updateHashMap
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "update"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "update" $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method getPaymentGatewayInterface {storeName paymentType} {
        my variable logUtil
        try {
            set paymentGatewayHashMap [[::StdUtil::getInstance] createHashMap]
            set whereKeyAndValue [[::StdUtil::getInstance] createHashMap]
            $whereKeyAndValue put [jstr [[::StoreFrontData::getInstance] jget NAME]] $storeName
            $whereKeyAndValue put [jstr [::PaymentGatewayData::staticGet_NAME]] [$paymentType getName]
            set paymentGatewayHashMap [my [jsupermethod [self class] getRow] $whereKeyAndValue]
            if {[expr {$paymentGatewayHashMap ne {}}]} {
                set userName [$paymentGatewayHashMap get [jstr [::UserData::staticGet_USERNAME]]]
                set password [$paymentGatewayHashMap get [jstr [::UserData::staticGet_PASSWORD]]]
                set special1 [$paymentGatewayHashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL1]]]
                set special2 [$paymentGatewayHashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL2]]]
                set special3 [$paymentGatewayHashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL3]]]
                set special4 [$paymentGatewayHashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL4]]]
                set special5 [$paymentGatewayHashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL5]]]
                set special6 [$paymentGatewayHashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL6]]]
                set special7 [$paymentGatewayHashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL7]]]
                set special8 [$paymentGatewayHashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL8]]]
                set special9 [$paymentGatewayHashMap get [jstr [::PaymentGatewayData::staticGet_SPECIAL9]]]
                set superCrypt [::SuperCrypt new [::PaymentGatewayData::staticGet_CRYPTNUM]]
                $paymentGatewayHashMap put [jstr [::UserData::staticGet_USERNAME]] [$superCrypt decrypt $userName]
                $paymentGatewayHashMap put [jstr [::UserData::staticGet_PASSWORD]] [$superCrypt decrypt $password]
                $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL1]] [$superCrypt decrypt $special1]
                $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL2]] [$superCrypt decrypt $special2]
                $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL3]] [$superCrypt decrypt $special3]
                $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL4]] [$superCrypt decrypt $special4]
                $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL5]] [$superCrypt decrypt $special5]
                $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL6]] [$superCrypt decrypt $special6]
                $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL7]] [$superCrypt decrypt $special7]
                $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL8]] [$superCrypt decrypt $special8]
                $paymentGatewayHashMap put [jstr [::PaymentGatewayData::staticGet_SPECIAL9]] [$superCrypt decrypt $special9]
                set paymentGatewayInterface [[::PaymentGatewayInterfaceFactory new] getInstance $paymentGatewayHashMap]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "getPaymentGatewayInterface()"
                }
                return $paymentGatewayInterface
            } else {
                return [[::PaymentGatewayInterfaceFactory new] getInstance $paymentType]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [string cat "Command Failed for paymentType: " [$paymentType getName]] [self] "getPaymentGatewayInterface" $e
            }
            return {}
        }
    }
    

    method findPaymentTypeVectorByStore {storeName} {
        my variable logUtil
        try {
            set paymentGatewayNameVector [::BasicArrayListD new]
            set paymentGatewayNameVector [my [jsupermethod [self class] getColumnWhere] [jstr [::PaymentGatewayData::staticGet_NAME]] [jstr [[::StoreFrontData::getInstance] jget NAME]] $storeName]
            if {[expr {$paymentGatewayNameVector ne {}}]} {
                set paymentGatewayVector [::BasicArrayListD new]
                set size [$paymentGatewayNameVector size]
                for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
                    set paymentTypeString [$paymentGatewayNameVector get $i]
                    set paymentType [[::BasicPaymentTypeUtil::getInstance] get $paymentTypeString]
                    $paymentGatewayVector add $paymentType
                }
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "findPaymentTypeVectorByStore()"
                }
                return $paymentGatewayVector
            } else {
                return [::BasicArrayListD new]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "findPaymentTypeVectorByStore" $e
            }
            return {}
        }
    }
    
    method remove {args} {
        if {[llength $args] == 2} {
            lassign $args storeName paymentType
        my variable logUtil
        try {
            set whereHashMap [[::StdUtil::getInstance] createHashMap]
            $whereHashMap put [jstr [[::StoreFrontData::getInstance] jget NAME]] $storeName
            $whereHashMap put [jstr [::PaymentGatewayData::staticGet_NAME]] [$paymentType getName]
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
    

    method createTableStatement {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]
        $stringBuffer append [my jget tableName]
        $stringBuffer append [[my jget sqlStrings] jget START]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_ID]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL]
        $stringBuffer append [[::EntryData::getInstance] jget ENABLE]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [[::StoreFrontData::getInstance] jget NAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_NAME]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::PaymentData::staticGet_METHOD]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_MODE]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_TESTPROTOCOL]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_TESTSERVER]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_TESTPORT]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_TESTPATH]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_SERVERPROTOCOL]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_SERVER]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_SERVERPORT]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_SERVERPATH]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::UserData::staticGet_USERNAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::UserData::staticGet_PASSWORD]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_TIMEOUT]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_PROXYPROTOCOL]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_PROXYSERVER]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_PROXYPORT]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_PROXYPATH]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_PROXYUSERNAME]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_PROXYPASSWORD]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_PROXYTIMEOUT]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_SPECIAL1]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_SPECIAL2]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_SPECIAL3]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_SPECIAL4]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_SPECIAL5]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_SPECIAL6]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_SPECIAL7]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_SPECIAL8]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_SPECIAL9]]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [[::EntryData::getInstance] jget LASTMODIFIED]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [[::EntryData::getInstance] jget TIMECREATED]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [[my jget sqlStrings] jget PRIMARY_KEY]
        $stringBuffer append [jstr [::PaymentGatewayData::staticGet_ID]]
        $stringBuffer append [[my jget sqlStrings] jget END]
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
jregisterclass {org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity} ::PaymentGatewayEntity {::PaymentGatewayEntityInterface}

namespace eval ::PaymentGatewayEntity {
}


