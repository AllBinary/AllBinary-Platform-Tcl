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
# package org.allbinary.data.tables.user.commerce.inventory.item
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::InventoryEntity]} {
    oo::define ::InventoryEntity superclass ::AbSqlBean
} else {
oo::class create ::InventoryEntity {
    superclass ::AbSqlBean
}
}

oo::define ::InventoryEntity {
    method initDefaults_InventoryEntity {} {
        my variable logUtil basicItemData tableName
        set logUtil {}
        set basicItemData {}
        set tableName {}
    }
    method initFields_InventoryEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        my jset tableName "basicinventory"
        return
    }
    
    constructor {} {
        my initDefaults_InventoryEntity
        next [::InventoryDbInitInfo new]
        my initFields_InventoryEntity
        my setTableName [my jget tableName]
    }
    

    method insert {values} {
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
    }
    
    method delete {args} {
        if {[llength $args] == 1} {
            lassign $args value
        my variable logUtil
        try {
            my [jsupermethod [self class] deleteWhere] [[my jget basicItemData] jget ID] $value
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] [[my jget commonStrings] jget delete]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] [[my jget commonStrings] jget delete] $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method getItems {storeFrontInterface} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
            [my jget logUtil] putF [string cat "Getting Items For: " [$storeFrontInterface getName]] [self] "getItems"
        }
        set itemVector [::BasicArrayListD new]
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        set itemHashMapVector [my [jsupermethod [self class] getRows] $keysAndValues]
        set size [$itemHashMapVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set itemHashMap [$itemHashMapVector get $i]
            if {[expr {$itemHashMap ne {}}]} {
                set category [$itemHashMap get [[my jget basicItemData] jget CATEGORY]]
                if {[expr {[expr {![[::StringValidationUtil::getInstance] isEmpty $category]}] && [jstartswith $category [$storeFrontInterface getCategoryPath]]}]} {
                    $itemVector add [::BasicItem new $itemHashMap]
                }
            }
        }
        return $itemVector
    }
    

    method getItem {id} {
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        $keysAndValues put [[my jget basicItemData] jget ID] $id
        set itemHashMap [my [jsupermethod [self class] getRow] $keysAndValues]
        if {[expr {$itemHashMap ne {}}]} {
            return [::BasicItem new $itemHashMap]
        } else {
            return {}
        }
    }
    
    method getWeight {args} {
        if {[llength $args] == 1} {
            lassign $args id
        my variable basicItemData
        return [my [jsupermethod [self class] getField] [$basicItemData jget ID] $id [$basicItemData jget WEIGHT]]
            return
        }
        return [next {*}$args]
    }
    

    method createTableStatement {} {
        my variable basicItemData
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]
        $stringBuffer append [my jget tableName]
        $stringBuffer append [[my jget sqlStrings] jget START]
        $stringBuffer append [$basicItemData jget ID]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [$basicItemData jget NUMBER]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [$basicItemData jget INBASKETS]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [$basicItemData jget WEIGHT]
        $stringBuffer append " VARCHAR(20) NOT NULL,"
        $stringBuffer append [[::EntryData::getInstance] jget ENABLE]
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
        $stringBuffer append [[::EntryData::getInstance] jget LASTMODIFIED]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [[::EntryData::getInstance] jget TIMECREATED]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [$basicItemData jget PRICE]
        $stringBuffer append " VARCHAR(20) NOT NULL,"
        $stringBuffer append [$basicItemData jget COMMENT]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [$basicItemData jget CUSTOMS]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [$basicItemData jget DOWNLOADS]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [$basicItemData jget GROUPS]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [$basicItemData jget OPTIONS]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [$basicItemData jget PERMISSIONS]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [$basicItemData jget SPECIALS]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [[my jget sqlStrings] jget PRIMARY_KEY]
        $stringBuffer append [$basicItemData jget ID]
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
    

    method update {updatedValues} {
        my variable basicItemData
        my [jsupermethod [self class] updateWhere] [$basicItemData jget ID] [$updatedValues get [$basicItemData jget ID]] $updatedValues
    }
    

    method dropTable {} {
        return [my [jsupermethod [self class] dropTable]]
    }
    
    method deleteWhere {args} {
        if {[llength $args] == 2} {
            lassign $args key value
        my [jsupermethod [self class] deleteWhere] $key $value
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity} ::InventoryEntity {::InventoryEntityInterface}

namespace eval ::InventoryEntity {
}


