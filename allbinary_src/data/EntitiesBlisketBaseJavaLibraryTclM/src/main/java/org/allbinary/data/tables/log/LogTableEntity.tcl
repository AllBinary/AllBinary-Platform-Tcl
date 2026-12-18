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
# package org.allbinary.data.tables.log
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::LogTableEntity]} {
    oo::define ::LogTableEntity superclass ::AbSqlBean
} else {
oo::class create ::LogTableEntity {
    superclass ::AbSqlBean
}
}

oo::define ::LogTableEntity {
    method initDefaults_LogTableEntity {} {
        my variable tableName
        set tableName {}
    }
    method initFields_LogTableEntity {} {
        my jset tableName "log"
        return
    }
    
    constructor {} {
        my initDefaults_LogTableEntity
        next [::LogDbInitInfo new]
        my initFields_LogTableEntity
        my setTableName [my jget tableName]
    }
    

    method createTableStatement {} {
        set abeHttpRequestInfoData [::AbeHttpRequestInfoData::getInstance]
        set stringBuffer [::StringMaker new]
        [[[[[[[[[[[[[[[[[[[$stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]] append [my jget tableName]] append [[my jget sqlStrings] jget START]] append [[my jget sqlStrings] jget ID]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [$abeHttpRequestInfoData jget HTTP_USER_AGENT]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [$abeHttpRequestInfoData jget REMOTE_HOST]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [$abeHttpRequestInfoData jget REMOTE_ADDRESS]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [$abeHttpRequestInfoData jget REQUEST_FILE_PATH]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [$abeHttpRequestInfoData jget REMOTE_PORT]] append [[my jget sqlTypeStrings] jget MAX_INT_UNSIGNED_NOT_NULL]] append [[::EntryData::getInstance] jget TIMECREATED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[my jget sqlStrings] jget PRIMARY_KEY]] append [[my jget sqlStrings] jget ID]] append [[my jget sqlStrings] jget END]
        return [jstr $stringBuffer]
    }
    
    method createTable {args} {
        if {[llength $args] == 0} {
        return [my [jsupermethod [self class] createTable] [my createTableStatement]]
            return
        }
        return [next {*}$args]
    }
    
    method deleteWhere {args} {
        if {[llength $args] == 2} {
            lassign $args key value
        my [jsupermethod [self class] deleteWhere] $key $value
            return
        }
        return [next {*}$args]
    }
    

    method insert {values} {
        my [jsupermethod [self class] insert] $values
    }
    

    method dropTable {} {
        return [my [jsupermethod [self class] dropTable]]
    }
}
jregisterclass {org.allbinary.data.tables.log.LogTableEntity} ::LogTableEntity {::LogTableEntityInterface}

namespace eval ::LogTableEntity {
}


