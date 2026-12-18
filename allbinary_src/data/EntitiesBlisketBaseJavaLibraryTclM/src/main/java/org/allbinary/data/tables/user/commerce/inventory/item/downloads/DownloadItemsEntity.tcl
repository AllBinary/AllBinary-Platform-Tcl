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
# package org.allbinary.data.tables.user.commerce.inventory.item.downloads
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::DownloadItemsEntity]} {
    oo::define ::DownloadItemsEntity superclass ::AbSqlBean
} else {
oo::class create ::DownloadItemsEntity {
    superclass ::AbSqlBean
}
}

oo::define ::DownloadItemsEntity {
    method initDefaults_DownloadItemsEntity {} {
        my variable logUtil basicItemData tableName
        set logUtil {}
        set basicItemData {}
        set tableName {}
    }
    method initFields_DownloadItemsEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        my jset tableName "downloaditems"
        return
    }
    
    constructor {} {
        my initDefaults_DownloadItemsEntity
        next [::InventoryDbInitInfo new]
        my initFields_DownloadItemsEntity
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
            my [jsupermethod [self class] deleteWhere] [::DownloadItemData::staticGet_ID] $value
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
    

    method update {updatedValues} {
        my [jsupermethod [self class] updateWhere] [::DownloadItemData::staticGet_ID] [$updatedValues get [::DownloadItemData::staticGet_ID]] $updatedValues
    }
    
    method getForItem {args} {
        if {[llength $args] == 1} {
            lassign $args id
        set returnVector [::BasicArrayListD new]
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        $keysAndValues put [[my jget basicItemData] jget ID] $id
        set vector [my [jsupermethod [self class] getRows] $keysAndValues]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set hashMap [$vector get $index]
            $returnVector add [::DownloadableItem new $hashMap]
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
            [my jget logUtil] putF [string cat "Found: " [jstr $size]] [self] "getForItem"
        }
        return $returnVector
            return
        }
        if {[llength $args] == 2} {
            lassign $args id downloadItemId
        set returnVector [::BasicArrayListD new]
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        $keysAndValues put [[my jget basicItemData] jget ID] $id
        $keysAndValues put [::DownloadItemData::staticGet_ID] $downloadItemId
        set vector [my [jsupermethod [self class] getRows] $keysAndValues]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set hashMap [$vector get $index]
            $returnVector add [::DownloadableItem new $hashMap]
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
            [my jget logUtil] putF [string cat "Found: " [jstr $size]] [self] "getForItem"
        }
        return $returnVector
            return
        }
        return [next {*}$args]
    }
    
    

    method createTableStatement {} {
        set stringBuffer [::StringMaker new]
        [[[[[[[[[[[[[[[[[[[[$stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]] append [my jget tableName]] append [[my jget sqlStrings] jget START]] append [::DownloadItemData::staticGet_ID]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[my jget basicItemData] jget ID]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[::EntryData::getInstance] jget ENABLE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::DownloadItemData::staticGet_SPECIAL_NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::DownloadItemData::staticGet_VERSION]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::DownloadItemData::staticGet_CHANGES]] append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]] append [::DownloadItemData::staticGet_SYSTEM]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::DownloadItemData::staticGet_PLATFORM]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::DownloadItemData::staticGet_LICENSE_FILE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        [[[[[[[[[[[[[[$stringBuffer append [::DownloadItemData::staticGet_FILE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::DownloadItemData::staticGet_SIZE]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [::DownloadItemData::staticGet_VALID_TIME]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [::DownloadItemData::staticGet_RETRIES]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[::EntryData::getInstance] jget TIMECREATED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[::EntryData::getInstance] jget LASTMODIFIED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[my jget sqlStrings] jget PRIMARY_KEY]] append [::DownloadItemData::staticGet_ID]] append [[my jget sqlStrings] jget END]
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
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity} ::DownloadItemsEntity {::DownloadItemsEntityInterface}

namespace eval ::DownloadItemsEntity {
}


