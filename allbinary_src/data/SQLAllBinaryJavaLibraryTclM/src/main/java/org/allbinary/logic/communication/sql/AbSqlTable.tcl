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
# package org.allbinary.logic.communication.sql
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBasic}

if {[info object isa class ::AbSqlTable]} {
    oo::define ::AbSqlTable superclass ::AbSqlBasic
} else {
oo::class create ::AbSqlTable {
    superclass ::AbSqlBasic
}
}

oo::define ::AbSqlTable {
    method initDefaults_AbSqlTable {} {
        my variable logUtil tableName METHOD_CREATED_TABLE METHOD_DROP_TABLE TABLE_CREATION_SUCCESS DROPPED_SUCCESS
        set logUtil {}
        set tableName {}
        set METHOD_CREATED_TABLE {}
        set METHOD_DROP_TABLE {}
        set TABLE_CREATION_SUCCESS {}
        set DROPPED_SUCCESS {}
    }
    method initFields_AbSqlTable {} {
        my jset logUtil [::LogUtil::getInstance]
        
        my jset METHOD_CREATED_TABLE "createTable()"
        my jset METHOD_DROP_TABLE "dropTable()"
        my jset TABLE_CREATION_SUCCESS "Table Creation Successful: "
        my jset DROPPED_SUCCESS " Dropped Successfully"
        return
    }
    
    constructor {databaseConnectionInfoInterface} {
        my initDefaults_AbSqlTable
        next $databaseConnectionInfoInterface
        my initFields_AbSqlTable
    }
    

    method setTableName {tableName} {
        my jset tableName $tableName
    }
    

    method getTableName {} {
        return [my jget tableName]
    }
    

    method createTable {data} {
        my variable logUtil tableName METHOD_CREATED_TABLE
        try {
            my executeSQLStatement $data
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat [string cat [string cat [my jget TABLE_CREATION_SUCCESS] $tableName] " with statement: "] $data] [self] $METHOD_CREATED_TABLE
            }
            return [string cat $tableName [[my jget sqlStrings] jget CREATE_RETURN]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [string cat [string cat [string cat "Table Creation Failed: " $tableName] " with statement: "] $data] [self] $METHOD_CREATED_TABLE $e
            }
            return [string cat [string cat "Failed to Create " $tableName] " table."]
        }
    }
    

    method dropTable {} {
        my variable logUtil tableName METHOD_DROP_TABLE
        set sqlStatement [string cat [[my jget sqlStrings] jget DROP_TABLE] $tableName]
        try {
            my executeSQLStatement $sqlStatement
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat [jstr [my jget SUCCESS_SQL_STATEMENT]] $sqlStatement] [self] $METHOD_DROP_TABLE
            }
            return [string cat $tableName [my jget DROPPED_SUCCESS]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [string cat [jstr [my jget FAILED_SQL_STATEMENT]] $sqlStatement] [self] $METHOD_DROP_TABLE $e
            }
            return [string cat [string cat "Failed to Drop " $tableName] " table."]
        }
    }
}
jregisterclass {org.allbinary.logic.communication.sql.AbSqlTable} ::AbSqlTable

namespace eval ::AbSqlTable {
}


