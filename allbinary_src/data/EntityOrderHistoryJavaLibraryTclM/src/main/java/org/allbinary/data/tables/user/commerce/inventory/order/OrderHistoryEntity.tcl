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
# package org.allbinary.data.tables.user.commerce.inventory.order
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::OrderHistoryEntity]} {
    oo::define ::OrderHistoryEntity superclass ::AbSqlBean
} else {
oo::class create ::OrderHistoryEntity {
    superclass ::AbSqlBean
}
}

oo::define ::OrderHistoryEntity {
    method initDefaults_OrderHistoryEntity {} {
        my variable logUtil tableName
        set logUtil {}
        set tableName {}
    }
    method initFields_OrderHistoryEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "orderhistory"
        return
    }
    
    constructor {} {
        my initDefaults_OrderHistoryEntity
        next [::HistoryDbInitInfo new]
        my initFields_OrderHistoryEntity
        my setTableName [my jget tableName]
    }
    
    method insert {args} {
        if {[llength $args] == 2} {
            lassign $args userName order
        my variable logUtil
        set vector [::BasicArrayListD new]
        try {
            set paymentInterface [[::PaymentEntity new] getDefault $userName]
            set billingAddress [[::BillingAddressesEntity new $userName] getDefault]
            set shippingAddress [[::ShippingAddressesEntity new $userName] getDefault]
            set abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
            set storeFrontInterface [::StoreFrontFactory::getInstance [$order getStoreName]]
            set shippingInterface [[::ShippingMethods new $abeClientInformation $storeFrontInterface] getShippingInterface [$order getShippingMethod]]
            set shippingCost [$shippingInterface getCost $order]
            set basketInterface [$order getBasket]
            set subTotal [$basketInterface getSubTotal]
            set taxRate [[[::TaxFactory::getInstance] getInstance $abeClientInformation $storeFrontInterface] getTaxRate $shippingAddress $storeFrontInterface]
            set tax [::Money new]
            set total [::Money new]
            $total add [jstr $shippingCost]
            $total add [jstr $subTotal]
            $tax add [jstr $total]
            $tax multiply $taxRate
            $total add [jstr $tax]
            set empty [[::StringUtil::getInstance] jget EMPTY_STRING]
            $vector add [[::OrderHistoryIdGenerator new] getNext]
            set ZERO [[::TableDataFactory::getInstance] jget ZERO_STRING]
            $vector add [$order getId]
            $vector add $userName
            $vector add [$order getStoreName]
            set calendar [::Calendar::getInstance]
            set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
            $vector add $ZERO
            $vector add $time
            $vector add $ZERO
            $vector add $ZERO
            $vector add [::OrderHistoryData::staticGet_PREPROCESSING]
            $vector add [$order getPaymentMethod]
            if {[expr {$paymentInterface ne {}}]} {
                $vector add [$paymentInterface getName]
                $vector add [$paymentInterface getType]
                $vector add [$paymentInterface getExpiration]
                set random [[::Random new] nextInt [::SuperCrypt::staticGet_KEYMAX]]
                $vector add [[::SuperCrypt new $random] encrypt [$paymentInterface getNumber]]
                $vector add [jstr $random]
            } else {
                $vector add $empty
                $vector add $empty
                $vector add $empty
                $vector add $empty
                $vector add $ZERO
            }
            if {[expr {$billingAddress ne {}}]} {
                $vector add [$billingAddress getName]
                $vector add [$billingAddress getStreet]
                $vector add [$billingAddress getCity]
                $vector add [$billingAddress getState]
                $vector add [$billingAddress getCode]
                $vector add [$billingAddress getCountry]
            } else {
                $vector add $empty
                $vector add $empty
                $vector add $empty
                $vector add $empty
                $vector add $empty
                $vector add $empty
            }
            if {[expr {$shippingAddress ne {}}]} {
                $vector add [$shippingAddress getName]
                $vector add [$shippingAddress getStreet]
                $vector add [$shippingAddress getCity]
                $vector add [$shippingAddress getState]
                $vector add [$shippingAddress getCode]
                $vector add [$shippingAddress getCountry]
            } else {
                $vector add $empty
                $vector add $empty
                $vector add $empty
                $vector add $empty
                $vector add $empty
                $vector add $empty
            }
            $vector add [$order getShippingMethod]
            $vector add [jstr $subTotal]
            $vector add [jstr $shippingCost]
            $vector add [jstr $tax]
            $vector add [jstr $total]
            $vector add [$order getSpecial]
            $vector add [$order getUserComments]
            $vector add [$order getUserCancelComments]
            $vector add [$order getStoreComments]
            $vector add [$order getStoreCancelComments]
            my insert $vector
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] [my jget INSERT]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [string cat "Command Failed: " [jstr $vector]] [self] [my jget INSERT] $e
            }
        }
            return
        }
        if {[llength $args] == 1} {
            lassign $args values
        my variable logUtil
        try {
            my [jsupermethod [self class] insert] $values
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] [my jget INSERT]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] [my jget INSERT] $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    
    method setStatus {args} {
        if {[llength $args] == 2} {
            lassign $args orderId status
        try {
            set calendar [::Calendar::getInstance]
            set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
            set updateHashMap [[::StdUtil::getInstance] createHashMap]
            $updateHashMap put [::OrderHistoryData::staticGet_STATUS] $status
            if {[expr {[jcompareto $status [::OrderHistoryData::staticGet_CANCELLED]] == 0}]} {
                $updateHashMap put [::OrderHistoryData::staticGet_CANCELDATE] $time
            } elseif {[expr {[jcompareto $status [::OrderHistoryData::staticGet_SHIPPED]] == 0}]} {
                $updateHashMap put [::OrderHistoryData::staticGet_SHIPPEDDATE] $time
            }
            my [jsupermethod [self class] updateWhere] [::OrderData::staticGet_ID] $orderId $updateHashMap
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "setStatus" $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    method setPaymentMethod {args} {
        if {[llength $args] == 2} {
            lassign $args orderId paymentMethod
        try {
            set calendar [::Calendar::getInstance]
            set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
            set updateHashMap [[::StdUtil::getInstance] createHashMap]
            $updateHashMap put [::PaymentData::staticGet_METHOD] $paymentMethod
            $updateHashMap put [::OrderHistoryData::staticGet_TRANSDATE] $time
            my [jsupermethod [self class] updateWhere] [::OrderData::staticGet_ID] $orderId $updateHashMap
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "setPaymentMethod" $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method getStoreOrders {storeFrontInterface} {
        set orderReviewVector [::BasicArrayListD new]
        set whereHashMap [[::StdUtil::getInstance] createHashMap]
        $whereHashMap put [[::StoreFrontData::getInstance] jget NAME] [$storeFrontInterface getName]
        set orderHashMapVector [my [jsupermethod [self class] getRows] $whereHashMap]
        set size [$orderHashMapVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set orderReviewHashMap [$orderHashMapVector get $i]
            set orderReview [::OrderHistory new [::Basket new] $orderReviewHashMap]
            $orderReviewVector add $orderReview
        }
        return $orderReviewVector
    }
    
    method getOrders {args} {
        if {[llength $args] == 1} {
            lassign $args userName
        set orderReviewVector [::BasicArrayListD new]
        set whereHashMap [[::StdUtil::getInstance] createHashMap]
        $whereHashMap put [::UserData::staticGet_USERNAME] $userName
        set orderHashMapVector [my [jsupermethod [self class] getRows] $whereHashMap]
        set size [$orderHashMapVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set orderReviewHashMap [$orderHashMapVector get $index]
            set orderReview [::OrderHistory new [::Basket new] $orderReviewHashMap]
            $orderReviewVector add $orderReview
        }
        return $orderReviewVector
            return
        }
        if {[llength $args] == 3} {
            lassign $args status fromDate toDate
        set orderReviewVector [::BasicArrayListD new]
        set whereHashMap [[::StdUtil::getInstance] createHashMap]
        $whereHashMap put [::OrderHistoryData::staticGet_STATUS] $status
        set orderHashMapVector [my [jsupermethod [self class] getRowsWhereBetween] $whereHashMap [::OrderHistoryData::staticGet_ORDERDATE] $fromDate $toDate]
        set size [$orderHashMapVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set orderReviewHashMap [$orderHashMapVector get $index]
            set orderReview [::OrderHistory new [::Basket new] $orderReviewHashMap]
            $orderReviewVector add $orderReview
        }
        return $orderReviewVector
            return
        }
        if {[llength $args] == 2} {
            lassign $args fromDate toDate
        set orderReviewVector [::BasicArrayListD new]
        set orderHashMapVector [my [jsupermethod [self class] getRowsWhereBetween] [::OrderHistoryData::staticGet_ORDERDATE] $fromDate $toDate]
        set size [$orderHashMapVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set orderReviewHashMap [$orderHashMapVector get $index]
            set orderReview [::OrderHistory new [::Basket new] $orderReviewHashMap]
            $orderReviewVector add $orderReview
        }
        return $orderReviewVector
            return
        }
        return [next {*}$args]
    }
    
    
    

    method getOrder {id} {
        set whereHashMap [[::StdUtil::getInstance] createHashMap]
        $whereHashMap put [::OrderData::staticGet_ID] $id
        set orderReviewHashMap [my [jsupermethod [self class] getRow] $whereHashMap]
        if {[expr {$orderReviewHashMap ne {}}]} {
            set orderHistory [::OrderHistory new [::Basket new] $orderReviewHashMap]
            return $orderHistory
        } else {
            return {}
        }
    }
    

    method createTableStatement {} {
        set entryData [::EntryData::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append "CREATE TABLE "
        $stringBuffer append [my jget tableName]
        $stringBuffer append " ("
        $stringBuffer append [$entryData jget ID]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [::OrderData::staticGet_ID]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [::UserData::staticGet_USERNAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [[::StoreFrontData::getInstance] jget NAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::OrderHistoryData::staticGet_SHIPPEDDATE]
        $stringBuffer append " BIGINT(19) UNSIGNED ,"
        $stringBuffer append [::OrderHistoryData::staticGet_ORDERDATE]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [::OrderHistoryData::staticGet_TRANSDATE]
        $stringBuffer append " BIGINT(19) UNSIGNED ,"
        $stringBuffer append [::OrderHistoryData::staticGet_CANCELDATE]
        $stringBuffer append " BIGINT(19) UNSIGNED ,"
        $stringBuffer append [::OrderHistoryData::staticGet_STATUS]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::PaymentData::staticGet_METHOD]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::PaymentData::staticGet_NAME]
        $stringBuffer append " VARCHAR(255) ,"
        $stringBuffer append [::PaymentData::staticGet_TYPE]
        $stringBuffer append " VARCHAR(255) ,"
        $stringBuffer append [::PaymentData::staticGet_EXPIRATION]
        $stringBuffer append " VARCHAR(255) ,"
        $stringBuffer append [::PaymentData::staticGet_NUMBER]
        $stringBuffer append " VARCHAR(255) ,"
        $stringBuffer append [$entryData jget ENCRYPTION]
        $stringBuffer append " BIGINT(19) UNSIGNED ,"
        $stringBuffer append [::BillingAddressData::staticGet_NAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::BillingAddressData::staticGet_STREET]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::BillingAddressData::staticGet_CITY]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::BillingAddressData::staticGet_STATE]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::BillingAddressData::staticGet_CODE]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::BillingAddressData::staticGet_COUNTRY]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::ShippingAddressData::staticGet_NAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::ShippingAddressData::staticGet_STREET]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::ShippingAddressData::staticGet_CITY]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::ShippingAddressData::staticGet_STATE]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::ShippingAddressData::staticGet_CODE]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::ShippingAddressData::staticGet_COUNTRY]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::ShippingMethodData::staticGet_NAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::OrderHistoryData::staticGet_SUBTOTAL]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::OrderHistoryData::staticGet_SHIPPINGCOST]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::OrderHistoryData::staticGet_TAX]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::OrderHistoryData::staticGet_TOTAL]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$entryData jget SPECIAL]
        $stringBuffer append " VARCHAR(255) ,"
        $stringBuffer append [::OrderData::staticGet_CUSTOMERCOMMENT]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [::OrderData::staticGet_CUSTOMERCANCELCOMMENT]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [::OrderData::staticGet_STORECOMMENT]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [::OrderData::staticGet_STORECANCELCOMMENT]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append "PRIMARY KEY("
        $stringBuffer append [$entryData jget ID]
        $stringBuffer append ") )"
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
    
    method update {args} {
        if {[llength $args] == 2} {
            lassign $args whereHashMap orderHashMap
        try {
            my updateWhere $whereHashMap $orderHashMap
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity} ::OrderHistoryEntity {::OrderHistoryEntityInterface}

namespace eval ::OrderHistoryEntity {
}


