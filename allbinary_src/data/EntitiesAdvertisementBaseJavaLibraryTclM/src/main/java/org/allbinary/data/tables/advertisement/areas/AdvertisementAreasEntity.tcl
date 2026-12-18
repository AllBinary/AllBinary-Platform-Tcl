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
# package org.allbinary.data.tables.advertisement.areas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::AdvertisementAreasEntity]} {
    oo::define ::AdvertisementAreasEntity superclass ::AbSqlBean
} else {
oo::class create ::AdvertisementAreasEntity {
    superclass ::AbSqlBean
}
}

oo::define ::AdvertisementAreasEntity {
    method initDefaults_AdvertisementAreasEntity {} {
        my variable logUtil tableName
        set logUtil {}
        set tableName {}
    }
    method initFields_AdvertisementAreasEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "advertisements"
        return
    }
    
    constructor {} {
        my initDefaults_AdvertisementAreasEntity
        next [::UserDbInitInfo new]
        my initFields_AdvertisementAreasEntity
        my setTableName [my jget tableName]
    }
    
    method delete {args} {
        if {[llength $args] == 1} {
            lassign $args value
        my variable logUtil
        try {
            my [jsupermethod [self class] deleteWhere] [[::EntryData::getInstance] jget ID] $value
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
    
    method get {args} {
        if {[llength $args] == 1} {
            lassign $args storeName
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        $keysAndValues put [[::StoreFrontData::getInstance] jget NAME] $storeName
        set hashMapVector [my [jsupermethod [self class] getRows] $keysAndValues]
        set vector [::BasicArrayListD new]
        set size [$hashMapVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set hashMap [$hashMapVector get $index]
            if {[expr {$hashMap ne {}}]} {
                $vector add [::AdvertisementArea new $hashMap]
            }
        }
        return $vector
            return
        }
        if {[llength $args] == 2} {
            lassign $args storeName advertisementAreaName
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        $keysAndValues put [[::StoreFrontData::getInstance] jget NAME] $storeName
        $keysAndValues put [[::AdvertisementAreaData::getInstance] jget NAME] $advertisementAreaName
        set hashMap [my [jsupermethod [self class] getRow] $keysAndValues]
        if {[expr {$hashMap ne {}}]} {
            return [::AdvertisementArea new $hashMap]
        } else {
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method createTableStatement {} {
        set advertisementAreaData [::AdvertisementAreaData::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]
        $stringBuffer append [my getTableName]
        $stringBuffer append [[my jget sqlStrings] jget START]
        [[[[[[[[[[[[[[[[$stringBuffer append [$advertisementAreaData jget NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [[::StoreFrontData::getInstance] jget NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [$advertisementAreaData jget DESCRIPTION]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [$advertisementAreaData jget CONSTRAINTS]] append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]] append [[::AdvertisementCampaignData::getInstance] jget NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [[::EntryData::getInstance] jget TIMECREATED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[::EntryData::getInstance] jget LASTMODIFIED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[my jget sqlStrings] jget PRIMARY_KEY]] append [$advertisementAreaData jget NAME]] append [[my jget sqlStrings] jget END]
        return [jstr $stringBuffer]
    }
    
    method createTable {args} {
        if {[llength $args] == 0} {
        set returnStr [my [jsupermethod [self class] createTable] [my createTableStatement]]
        return $returnStr
            return
        }
        return [next {*}$args]
    }
    

    method update {updatedValues} {
        my [jsupermethod [self class] updateWhere] [[::AdvertisementAreaData::getInstance] jget NAME] [$updatedValues get [[::AdvertisementAreaData::getInstance] jget NAME]] $updatedValues
    }
    

    method dropTable {} {
        return [my [jsupermethod [self class] dropTable]]
    }
    

    method insert {values} {
        my [jsupermethod [self class] insert] $values
    }
}
jregisterclass {org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntity} ::AdvertisementAreasEntity {::AdvertisementAreasEntityInterface}

namespace eval ::AdvertisementAreasEntity {
}


