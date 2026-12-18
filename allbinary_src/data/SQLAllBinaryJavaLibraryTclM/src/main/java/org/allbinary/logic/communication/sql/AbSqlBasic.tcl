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

if {[info object isa class ::AbSqlBasic]} {
    oo::define ::AbSqlBasic superclass ::JObject
} else {
oo::class create ::AbSqlBasic {
    superclass ::JObject
}
}

oo::define ::AbSqlBasic {
    method initDefaults_AbSqlBasic {} {
        my variable logUtil sqlConnectionPool databaseConnectionInfoInterface connectAttemptCounter conn stringUtil commonStrings commonSeps stdUtil sqlTypeStrings sqlStrings INSERT UPDATE FAILED_SQL_STATEMENT SUCCESS_SQL_STATEMENT METHOD_EXECUTED_SQL_STATEMENT METHOD_CREATE DATABASE_CREATED_LABEL DATABASE_CREATION_FAILED_LABEL SQL_CONNECTION_FAILED SQL_CONNECTION_RETRYING SQL_CONNECTION_RETRY METHOD_CREATE_CONNECTION METHOD_INITIALIZE LOAD_JDBC_DRIVER_FAILED_LABEL
        set logUtil {}
        set sqlConnectionPool {}
        set databaseConnectionInfoInterface {}
        set connectAttemptCounter 0
        set conn {}
        set stringUtil {}
        set commonStrings {}
        set commonSeps {}
        set stdUtil {}
        set sqlTypeStrings {}
        set sqlStrings {}
        set INSERT {}
        set UPDATE {}
        set FAILED_SQL_STATEMENT {}
        set SUCCESS_SQL_STATEMENT {}
        set METHOD_EXECUTED_SQL_STATEMENT {}
        set METHOD_CREATE {}
        set DATABASE_CREATED_LABEL {}
        set DATABASE_CREATION_FAILED_LABEL {}
        set SQL_CONNECTION_FAILED {}
        set SQL_CONNECTION_RETRYING {}
        set SQL_CONNECTION_RETRY {}
        set METHOD_CREATE_CONNECTION {}
        set METHOD_INITIALIZE {}
        set LOAD_JDBC_DRIVER_FAILED_LABEL {}
    }
    method initFields_AbSqlBasic {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset sqlConnectionPool [::SqlConnectionPool::getInstance]
        
        
        
        my jset stringUtil [::StringUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        my jset stdUtil [::StdUtil::getInstance]
        my jset sqlTypeStrings [::SqlTypeStrings::getInstance]
        my jset sqlStrings [::SqlStrings::getInstance]
        my jset INSERT "insert"
        my jset UPDATE "update"
        my jset FAILED_SQL_STATEMENT "Failed\nSQL Statement: "
        my jset SUCCESS_SQL_STATEMENT "Success\nSQL Statement: "
        my jset METHOD_EXECUTED_SQL_STATEMENT "executedSQLStatement"
        my jset METHOD_CREATE "create"
        my jset DATABASE_CREATED_LABEL "Database Created: "
        my jset DATABASE_CREATION_FAILED_LABEL "Database Creation Failed: "
        my jset SQL_CONNECTION_FAILED "SQL Connection Failed"
        my jset SQL_CONNECTION_RETRYING "SQL Connection Retrying"
        my jset SQL_CONNECTION_RETRY "SQL Connection Retry"
        my jset METHOD_CREATE_CONNECTION "createConnection()"
        my jset METHOD_INITIALIZE "initialize"
        my jset LOAD_JDBC_DRIVER_FAILED_LABEL "Load JDBC Driver Failed: "
        return
    }
    
    constructor {databaseConnectionInfoInterface} {
        my initDefaults_AbSqlBasic
        next
        my initFields_AbSqlBasic
        my jset databaseConnectionInfoInterface $databaseConnectionInfoInterface
        my jset connectAttemptCounter 0
        my jset conn {}
    }
    

    method executeSQLStatement {statement} {
        my variable conn
        try {
            my initialize
            set stmt [$conn createStatement]
            $stmt execute $statement
            set rset [$stmt getResultSet]
            $stmt close
            set tempConnection $conn
            my jset conn {}
            [my jget sqlConnectionPool] add [[my getDatabaseConnectionInfoInterface] getUrl] $tempConnection
            return $rset
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                [my jget logUtil] put [string cat [my jget FAILED_SQL_STATEMENT] $statement] [self] [my jget METHOD_EXECUTED_SQL_STATEMENT] $e
            }
            $conn close
            my jset conn {}
            ::error $e
        }
    }
    

    method create {databaseName} {
        my variable logUtil sqlStrings METHOD_CREATE DATABASE_CREATION_FAILED_LABEL
        try {
            my executeSQLStatement [string cat [$sqlStrings jget CREATE_DATABASE] $databaseName]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat [my jget DATABASE_CREATED_LABEL] $databaseName] [self] $METHOD_CREATE
            }
            return [string cat $databaseName [$sqlStrings jget CREATE_RETURN]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [string cat $DATABASE_CREATION_FAILED_LABEL $databaseName] [self] $METHOD_CREATE $e
            }
            return [string cat $DATABASE_CREATION_FAILED_LABEL $databaseName]
        }
    }
    

    method createConnection {} {
        my variable logUtil connectAttemptCounter METHOD_CREATE_CONNECTION
        try {
            my jset conn [[my jget sqlConnectionPool] get [[my getDatabaseConnectionInfoInterface] getUrl]]
        } on error {se jcatchOptions} {
            set se [jcaughtThrowable $se $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [my jget SQL_CONNECTION_RETRYING] [self] $METHOD_CREATE_CONNECTION $se
            }
            try {
                [::Thread::currentThread] sleep 2000
                if {[expr {$connectAttemptCounter < 10}]} {
                    my jpostinc connectAttemptCounter 1
                    my initialize
                }
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                    $logUtil put [string cat [my jget SQL_CONNECTION_RETRY] [$se getMessage]] [self] $METHOD_CREATE_CONNECTION $e
                }
            }
        }
    }
    

    method initialize {} {
        my variable logUtil METHOD_INITIALIZE
        try {
            if {1} {
                try {
                    set loader [[::Thread::currentThread] getContextClassLoader]
                    set jdbcDriverClass [$loader loadClass [[my getDatabaseConnectionInfoInterface] getJdbcDriver]]
                    $jdbcDriverClass newInstance
                } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                        $logUtil put [string cat [my jget LOAD_JDBC_DRIVER_FAILED_LABEL] [[my getDatabaseConnectionInfoInterface] getJdbcDriver]] [self] $METHOD_INITIALIZE $e
                    }
                }
            }
            my createConnection
        } on error {se jcatchOptions} {
            set se [jcaughtThrowable $se $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [my jget SQL_CONNECTION_FAILED] [self] $METHOD_INITIALIZE $se
            }
        }
    }
    

    method getDatabaseConnectionInfoInterface {} {
        return [my jget databaseConnectionInfoInterface]
    }
    

    method setDatabaseConnectionInfoInterface {databaseConnectionInfoInterface} {
        my jset databaseConnectionInfoInterface $databaseConnectionInfoInterface
    }
}
jregisterclass {org.allbinary.logic.communication.sql.AbSqlBasic} ::AbSqlBasic

namespace eval ::AbSqlBasic {
}


