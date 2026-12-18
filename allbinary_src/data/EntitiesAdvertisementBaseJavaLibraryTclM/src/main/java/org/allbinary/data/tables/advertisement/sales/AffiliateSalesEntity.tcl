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
# package org.allbinary.data.tables.advertisement.sales
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::AffiliateSalesEntity]} {
    oo::define ::AffiliateSalesEntity superclass ::AbSqlBean
} else {
oo::class create ::AffiliateSalesEntity {
    superclass ::AbSqlBean
}
}

oo::define ::AffiliateSalesEntity {
    method initDefaults_AffiliateSalesEntity {} {
        my variable logUtil tableName
        set logUtil {}
        set tableName {}
    }
    method initFields_AffiliateSalesEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "affiliate"
        return
    }
    
    constructor {} {
        my initDefaults_AffiliateSalesEntity
        next [::UserDbInitInfo new]
        my initFields_AffiliateSalesEntity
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
    

    method createTableStatement {} {
        set entryData [::EntryData::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]
        $stringBuffer append [my getTableName]
        $stringBuffer append [[my jget sqlStrings] jget START]
        [[[[[[[[[[[[[[$stringBuffer append [$entryData jget ID]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[::StoreFrontData::getInstance] jget NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::GroupData::staticGet_NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::DynamicObjectData::staticGet_NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [$entryData jget TIMECREATED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [$entryData jget LASTMODIFIED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[my jget sqlStrings] jget PRIMARY_KEY]] append [$entryData jget ID]] append [[my jget sqlStrings] jget END]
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
        my [jsupermethod [self class] updateWhere] [[::EntryData::getInstance] jget ID] [$updatedValues get [[::EntryData::getInstance] jget ID]] $updatedValues
    }
    

    method dropTable {} {
        return [my [jsupermethod [self class] dropTable]]
    }
    

    method insert {values} {
        my [jsupermethod [self class] insert] $values
    }
}
jregisterclass {org.allbinary.data.tables.advertisement.sales.AffiliateSalesEntity} ::AffiliateSalesEntity {::AffiliateSalesEntityInterface}

namespace eval ::AffiliateSalesEntity {
}


