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

if {[info object isa class ::OrderItemsEntity]} {
    oo::define ::OrderItemsEntity superclass ::AbSqlBean
} else {
oo::class create ::OrderItemsEntity {
    superclass ::AbSqlBean
}
}

oo::define ::OrderItemsEntity {
    method initDefaults_OrderItemsEntity {} {
        my variable logUtil basicItemData tableName
        set logUtil {}
        set basicItemData {}
        set tableName {}
    }
    method initFields_OrderItemsEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        my jset tableName "orderitems"
        return
    }
    
    constructor {} {
        my initDefaults_OrderItemsEntity
        next [::HistoryDbInitInfo new]
        my initFields_OrderItemsEntity
        my setTableName [my jget tableName]
    }
    
    method insert {args} {
        if {[llength $args] == 2} {
            lassign $args userName order
        my variable logUtil
        set vector [::BasicArrayListD new]
        try {
            set basket [$order getBasket]
            set items [$basket getIds]
            set ZERO_STRING [[::TableDataFactory::getInstance] jget ZERO_STRING]
            set EMPTY_STRING [[::StringUtil::getInstance] jget EMPTY_STRING]
            set inventoryEntity [[::InventoryEntityFactory::getInstance] getInventoryEntityInstance]
            set itemsArray [$items toArray]
            set itemsSize [$itemsArray length]
            for {set i 0} {[expr {$i < $itemsSize}]} {jpostincr i 1} {
                set item [$itemsArray get $i]
                set itemInterface [$inventoryEntity getItem $item]
                set vector [::BasicArrayListD new]
                $vector add [[::OrderItemIdGenerator new] getNext]
                $vector add [$order getId]
                $vector add [[::TableDataFactory::getInstance] jget INTEGER_MAX_VALUE_STRING]
                $vector add $userName
                $vector add [$order getStoreName]
                $vector add [$itemInterface getId]
                $vector add [jstr [$basket getNumberOf $item]]
                $vector add [$itemInterface getNewOrUsed]
                $vector add [$itemInterface getSummary]
                $vector add [$itemInterface getDistributor]
                $vector add [$itemInterface getIdUsedByDistributor]
                $vector add [$itemInterface getProducedBy]
                $vector add [$itemInterface getProductionDate]
                $vector add [$itemInterface getStartProductionDate]
                $vector add [$itemInterface getDescription]
                $vector add [$itemInterface getKeywords]
                $vector add [$itemInterface getCategory]
                $vector add [$itemInterface getType]
                $vector add [$itemInterface getSmallImage]
                $vector add [$itemInterface getMediumImage]
                $vector add [$itemInterface getLargeImage]
                $vector add [$itemInterface getWeight]
                $vector add [jstr [$itemInterface getPrice]]
                $vector add [$itemInterface getComment]
                $vector add [$itemInterface getCustoms]
                $vector add [$itemInterface getDownloads]
                $vector add $EMPTY_STRING
                $vector add $EMPTY_STRING
                $vector add $EMPTY_STRING
                $vector add $EMPTY_STRING
                $vector add $EMPTY_STRING
                $vector add $EMPTY_STRING
                $vector add $EMPTY_STRING
                $vector add $EMPTY_STRING
                $vector add $EMPTY_STRING
                $vector add $EMPTY_STRING
                $vector add $EMPTY_STRING
                $vector add $EMPTY_STRING
                $vector add $EMPTY_STRING
                $vector add $ZERO_STRING
                $vector add $ZERO_STRING
                $vector add $ZERO_STRING
                $vector add $ZERO_STRING
                my insert $vector
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat "Command Success Added: " [jstr [$items size]]] [self] [my jget INSERT]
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
        my [jsupermethod [self class] insert] $values
            return
        }
        return [next {*}$args]
    }
    

    method setStatus {orderId groupId status} {
        try {
            set whereHashMap [[::StdUtil::getInstance] createHashMap]
            set updateHashMap [[::StdUtil::getInstance] createHashMap]
            $whereHashMap put [::OrderData::staticGet_ID] $orderId
            $whereHashMap put [::ShippingMethodData::staticGet_GROUP] $groupId
            $updateHashMap put [::OrderHistoryData::staticGet_STATUS] $status
            my [jsupermethod [self class] updateWhere] $whereHashMap $updateHashMap
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "setStatus" $e
            }
        }
    }
    

    method isEverythingShipped {orderId} {
        try {
            set itemStatusVector [my [jsupermethod [self class] getColumnWhere] [::OrderHistoryData::staticGet_STATUS] [::OrderData::staticGet_ID] $orderId]
            set size [$itemStatusVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set status [$itemStatusVector get $index]
                if {[expr {[jcompareto $status [::OrderHistoryData::staticGet_SHIPPED]] != 0}]} {
                    return false
                }
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "isEverythingShipped" $e
            }
            return false
        }
    }
    

    method getBasketReview {orderId} {
        my variable basicItemData
        try {
            set basketReview [::BasketReview new]
            set keyValues [[::StdUtil::getInstance] createHashMap]
            $keyValues put [::OrderData::staticGet_ID] $orderId
            set items [my [jsupermethod [self class] getRows] $keyValues]
            set entryData [::EntryData::getInstance]
            if {[expr {[expr {$items ne {}}] && [expr {[$items size] > 0}]}]} {
                set EMPTY_STRING [[::StringUtil::getInstance] jget EMPTY_STRING]
                set itemsArray [$items toArray]
                set itemsSize [$itemsArray length]
                for {set i 0} {[expr {$i < $itemsSize}]} {jpostincr i 1} {
                    set itemHashMap [$itemsArray get $i]
                    $itemHashMap put [$basicItemData jget INBASKETS] $EMPTY_STRING
                    $itemHashMap put [$entryData jget ENABLE] $EMPTY_STRING
                    $itemHashMap put [$entryData jget TIMECREATED] $EMPTY_STRING
                    $itemHashMap put [$entryData jget LASTMODIFIED] $EMPTY_STRING
                    $itemHashMap put [$basicItemData jget GROUPS] $EMPTY_STRING
                    $itemHashMap put [$basicItemData jget OPTIONS] $EMPTY_STRING
                    $itemHashMap put [$basicItemData jget PERMISSIONS] $EMPTY_STRING
                    $itemHashMap put [$basicItemData jget SPECIALS] $EMPTY_STRING
                    set item [::Item new $itemHashMap]
                    $basketReview addItem $item
                }
                return $basketReview
            } else {
                return {}
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "getBasketReview" $e
            }
            return {}
        }
    }
    

    method createTableStatement {} {
        my variable basicItemData
        set entryData [::EntryData::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append "CREATE TABLE "
        $stringBuffer append [my jget tableName]
        $stringBuffer append " ("
        $stringBuffer append [$entryData jget ID]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [::OrderData::staticGet_ID]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [::ShippingMethodData::staticGet_GROUP]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [::UserData::staticGet_USERNAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [[::StoreFrontData::getInstance] jget NAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget ID]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget NUMBER]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget NEWORUSED]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget SUMMARY]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget DISTRIBUTOR]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget IDUSEDBYDISTRIBUTOR]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget PRODUCEDBY]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget PRODUCTIONDATE]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget STARTPRODUCTIONDATE]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget DESCRIPTION]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [$basicItemData jget KEYWORDS]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget CATEGORY]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget TYPE]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget SMALLIMAGE]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget MEDIUMIMAGE]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget LARGEIMAGE]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget WEIGHT]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$basicItemData jget PRICE]
        $stringBuffer append " VARCHAR(20) NOT NULL,"
        $stringBuffer append [$basicItemData jget COMMENT]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [$basicItemData jget CUSTOMS]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [$basicItemData jget DOWNLOADS]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [::ShippingMethodData::staticGet_COST]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::OrderHistoryData::staticGet_TAX]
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
        $stringBuffer append [$entryData jget SPECIAL]
        $stringBuffer append " VARCHAR(255) ,"
        $stringBuffer append [::OrderHistoryData::staticGet_STATUS]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::OrderHistoryData::staticGet_CANCELINFO]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::OrderHistoryData::staticGet_CANCELTYPE]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [::OrderHistoryData::staticGet_SHIPPEDDATE]
        $stringBuffer append " BIGINT(19) UNSIGNED ,"
        $stringBuffer append [::OrderHistoryData::staticGet_ORDERDATE]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [::OrderHistoryData::staticGet_TRANSDATE]
        $stringBuffer append " BIGINT(19) UNSIGNED ,"
        $stringBuffer append [::OrderHistoryData::staticGet_CANCELDATE]
        $stringBuffer append " BIGINT(19) UNSIGNED ,"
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
    
}
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity} ::OrderItemsEntity {::OrderItemsEntityInterface}

namespace eval ::OrderItemsEntity {
}


