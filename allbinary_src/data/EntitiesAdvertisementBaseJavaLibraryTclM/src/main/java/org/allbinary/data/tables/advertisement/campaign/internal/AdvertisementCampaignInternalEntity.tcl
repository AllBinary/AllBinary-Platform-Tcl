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
# package org.allbinary.data.tables.advertisement.campaign.internal
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::AdvertisementCampaignInternalEntity]} {
    oo::define ::AdvertisementCampaignInternalEntity superclass ::AbSqlBean
} else {
oo::class create ::AdvertisementCampaignInternalEntity {
    superclass ::AbSqlBean
}
}

oo::define ::AdvertisementCampaignInternalEntity {
    method initDefaults_AdvertisementCampaignInternalEntity {} {
        my variable logUtil tableName
        set logUtil {}
        set tableName {}
    }
    method initFields_AdvertisementCampaignInternalEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "adCampaignInternal"
        return
    }
    
    constructor {} {
        my initDefaults_AdvertisementCampaignInternalEntity
        next [::UserDbInitInfo new]
        my initFields_AdvertisementCampaignInternalEntity
        my setTableName [my jget tableName]
    }
    
    method delete {args} {
        if {[llength $args] == 1} {
            lassign $args value
        my variable logUtil
        try {
            my [jsupermethod [self class] deleteWhere] [[::StoreFrontData::getInstance] jget NAME] $value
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
    

    method getCampaignsInStore {storeName} {
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        $keysAndValues put [[::StoreFrontData::getInstance] jget NAME] $storeName
        set hashMapVector [my [jsupermethod [self class] getRows] $keysAndValues]
        set vector [::BasicArrayListD new]
        set size [$hashMapVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set hashMap [$hashMapVector get $index]
            if {[expr {$hashMap ne {}}]} {
                $vector add [::AdvertisementCampaign new $hashMap]
            }
        }
        return [::AdvertisementCampaigns new $vector]
    }
    
    method get {args} {
        if {[llength $args] == 2} {
            lassign $args storeName name
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        $keysAndValues put [[::StoreFrontData::getInstance] jget NAME] $storeName
        $keysAndValues put [[::AdvertisementCampaignData::getInstance] jget NAME] $name
        set hashMap [my [jsupermethod [self class] getRow] $keysAndValues]
        if {[expr {$hashMap ne {}}]} {
            return [::AdvertisementCampaign new $hashMap]
        } else {
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    

    method update {updatedValues} {
        my [jsupermethod [self class] updateWhere] [[[::EntryData::getInstance] getInstance] jget ID] [$updatedValues get [[[::EntryData::getInstance] getInstance] jget ID]] $updatedValues
    }
    

    method createTableStatement {} {
        set entryData [[::EntryData::getInstance] getInstance]
        set advertisementCampaignData [::AdvertisementCampaignData::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]
        $stringBuffer append [my getTableName]
        $stringBuffer append [[my jget sqlStrings] jget START]
        [[[[[[[[[[[[[[[[[[[[$stringBuffer append [$entryData jget ID]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[::StoreFrontData::getInstance] jget NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [$advertisementCampaignData jget NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [$advertisementCampaignData jget DESCRIPTION]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [$advertisementCampaignData jget CONFIG]] append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]] append [[::TimeData::getInstance] jget START]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[::TimeData::getInstance] jget END]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [$entryData jget TIMECREATED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [$entryData jget LASTMODIFIED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[my jget sqlStrings] jget PRIMARY_KEY]] append [$entryData jget ID]] append [[my jget sqlStrings] jget END]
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
    

    method dropTable {} {
        return [my [jsupermethod [self class] dropTable]]
    }
    

    method insert {values} {
        my [jsupermethod [self class] insert] $values
    }
}
jregisterclass {org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntity} ::AdvertisementCampaignInternalEntity {::AdvertisementCampaignInternalEntityInterface}

namespace eval ::AdvertisementCampaignInternalEntity {
}


