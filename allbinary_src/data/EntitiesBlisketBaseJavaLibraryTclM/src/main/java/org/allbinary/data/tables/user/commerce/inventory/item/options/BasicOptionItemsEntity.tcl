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
# package org.allbinary.data.tables.user.commerce.inventory.item.options
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::BasicOptionItemsEntity]} {
    oo::define ::BasicOptionItemsEntity superclass ::AbSqlBean
} else {
oo::class create ::BasicOptionItemsEntity {
    superclass ::AbSqlBean
}
}

oo::define ::BasicOptionItemsEntity {
    method initDefaults_BasicOptionItemsEntity {} {
        my variable logUtil basicItemData tableName
        set logUtil {}
        set basicItemData {}
        set tableName {}
    }
    method initFields_BasicOptionItemsEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        my jset tableName "basicoptionitems"
        return
    }
    
    constructor {} {
        my initDefaults_BasicOptionItemsEntity
        next [::InventoryDbInitInfo new]
        my initFields_BasicOptionItemsEntity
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
    

    method createTableStatement {} {
        my variable basicItemData
        set stringBuffer [::StringMaker new]
        [[[[$stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]] append [my jget tableName]] append [[my jget sqlStrings] jget START]] append [$basicItemData jget ID]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        [[[[[$stringBuffer append [::BasicOptionItemData::staticGet_OPTION_ONE_TITLE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::BasicOptionItemData::staticGet_DEFAULT_OPTION_ITEM]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [::BasicOptionItemData::staticGet_DEFAULT_OPTION_VALUE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        [[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[$stringBuffer append [::BasicOptionItemData::staticGet_OPTION_ONE_ONE_ITEM]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_ONE_VALUE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_TWO_ITEM]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_TWO_VALUE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_THREE_ITEM]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_THREE_VALUE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_FOUR_ITEM]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_FOUR_VALUE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_FIVE_ITEM]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_FIVE_VALUE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_SIX_ITEM]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_SIX_VALUE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_SEVEN_ITEM]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_SEVEN_VALUE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_EIGHT_ITEM]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_EIGHT_VALUE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_NINE_ITEM]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [::BasicOptionItemData::staticGet_OPTION_ONE_NINE_VALUE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [[::EntryData::getInstance] jget TIMECREATED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[::EntryData::getInstance] jget LASTMODIFIED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[my jget sqlStrings] jget PRIMARY_KEY]] append [$basicItemData jget ID]] append [[my jget sqlStrings] jget END]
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
}
jregisterclass {org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntity} ::BasicOptionItemsEntity {::BasicOptionItemsEntityInterface}

namespace eval ::BasicOptionItemsEntity {
}


