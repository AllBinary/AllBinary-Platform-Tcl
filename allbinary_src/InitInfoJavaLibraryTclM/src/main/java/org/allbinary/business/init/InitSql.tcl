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
# package org.allbinary.business.init

if {[info object isa class ::InitSql]} {
    oo::define ::InitSql superclass ::JObject
} else {
oo::class create ::InitSql {
    superclass ::JObject
}
}

oo::define ::InitSql {
    method initDefaults_InitSql {} {
        my variable stringUtil commonSeps sqlTypeStrings sqlStrings stdUtil INSERT UPDATE databaseConnectionInfoInterface userid password tableName conn useridAndPassword SUCCESS_SQL_STATEMENT FAILED_SQL_STATEMENT INIT_SQL commonStrings EQUAL_QUOTE METHOD_GET_ROW METHOD_UPDATE_WHERE ROW_VALUE_LABEL NO_RESULTS_IN_RESULT_SET INSERT_END
        set stringUtil {}
        set commonSeps {}
        set sqlTypeStrings {}
        set sqlStrings {}
        set stdUtil {}
        set INSERT {}
        set UPDATE {}
        set databaseConnectionInfoInterface {}
        set userid {}
        set password {}
        set tableName {}
        set conn {}
        set useridAndPassword false
        set SUCCESS_SQL_STATEMENT {}
        set FAILED_SQL_STATEMENT {}
        set INIT_SQL {}
        set commonStrings {}
        set EQUAL_QUOTE {}
        set METHOD_GET_ROW {}
        set METHOD_UPDATE_WHERE {}
        set ROW_VALUE_LABEL {}
        set NO_RESULTS_IN_RESULT_SET {}
        set INSERT_END {}
    }
    method initFields_InitSql {} {
        my jset stringUtil [::StringUtil::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        my jset sqlTypeStrings [::SqlTypeStrings::getInstance]
        my jset sqlStrings [::SqlStrings::getInstance]
        my jset stdUtil [::StdUtil::getInstance]
        my jset INSERT "insert"
        my jset UPDATE "update"
        
        
        
        
        
        
        my jset SUCCESS_SQL_STATEMENT "Success\nSQL Statement: "
        my jset FAILED_SQL_STATEMENT "Failed\nSQL Statement: "
        my jset INIT_SQL "InitSql"
        my jset commonStrings [::CommonStrings::getInstance]
        my jset EQUAL_QUOTE "=\""
        my jset METHOD_GET_ROW "getRow()"
        my jset METHOD_UPDATE_WHERE "updateWhere()"
        my jset ROW_VALUE_LABEL "Row Value: "
        my jset NO_RESULTS_IN_RESULT_SET "No Results in ResultSet"
        my jset INSERT_END "')"
        return
    }
    
    constructor {databaseConnectionInfoInterface} {
        my initDefaults_InitSql
        next
        my initFields_InitSql
        my setDatabaseConnectionInfoInterface $databaseConnectionInfoInterface
    }
    

    method setTable {tableName} {
        my jset tableName $tableName
    }
    

    method setDatabaseConnectionInfoInterface {databaseConnectionInfoInterface} {
        my jset databaseConnectionInfoInterface $databaseConnectionInfoInterface
    }
    

    method createTable {tableData} {
        my variable INIT_SQL
        try {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Creating Table: "
            $stringBuffer append $tableData
            ::PreLogUtil::put [jstr $stringBuffer] $INIT_SQL "createTable()"
            my executeSQLStatement $tableData
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] $INIT_SQL "createTable()" $e
            }
            return false
        }
    }
    

    method dropTable {} {
        set sqlStatement [string cat [[my jget sqlStrings] jget DROP_TABLE] [my jget tableName]]
        try {
            my executeSQLStatement $sqlStatement
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] [my jget INIT_SQL] "dropTables()" $e
            }
            return false
        }
    }
    

    method getRow {keysAndValues} {
        my variable sqlStrings INIT_SQL METHOD_GET_ROW
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$sqlStrings jget SELECT_ALL_FROM]
        $stringBuffer append [my jget tableName]
        $stringBuffer append [$sqlStrings jget WHERE]
        try {
            set result {}
            set set [$keysAndValues keySet]
            set keyArray [$set toArray]
            set size [$keyArray length]
            for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
                set key [$keyArray get $i]
                set value [jstringfrom [$keysAndValues get $key]]
                $stringBuffer append $key
                $stringBuffer append [$sqlStrings jget EQUAL_QUOTE]
                $stringBuffer append [my getValue $value]
                $stringBuffer append [$sqlStrings jget CLOSE_QUOTE]
                if {[expr {$i < [jint [expr {$size - 1}]]}]} {
                    $stringBuffer append [$sqlStrings jget AND]
                }
            }
            set sqlStatement [jstr $stringBuffer]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                ::PreLogUtil::put [string cat [$sqlStrings jget SQL_STATEMENT_LABEL] $sqlStatement] $INIT_SQL $METHOD_GET_ROW
            }
            set rset [my executeSQLStatement $sqlStatement]
            set resultSetMetaData [$rset getMetaData]
            while {[$rset next]} {
                set result [[my jget stdUtil] createHashMap]
                set columnCount [$resultSetMetaData getColumnCount]
                for {set index 1} {[expr {$index <= $columnCount}]} {jpostincr index 1} {
                    set columnName [$resultSetMetaData getColumnName $index]
                    set field [$rset getString $columnName]
                    $result put $columnName $field
                }
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    ::PreLogUtil::put [string cat [my jget ROW_VALUE_LABEL] [jstr $result]] $INIT_SQL $METHOD_GET_ROW
                }
                return $result
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                ::PreLogUtil::put [my jget NO_RESULTS_IN_RESULT_SET] $INIT_SQL $METHOD_GET_ROW
            }
            return {}
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                ::PreLogUtil::putOE [string cat [my jget FAILED_SQL_STATEMENT] [jstr $stringBuffer]] $INIT_SQL $METHOD_GET_ROW $e
            }
            return {}
        }
    }
    

    method updateWhere {key value updatedKeyValuePairs} {
        my variable commonSeps sqlStrings INIT_SQL METHOD_UPDATE_WHERE
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$sqlStrings jget UPDATE]
        $stringBuffer append [my jget tableName]
        $stringBuffer append [$sqlStrings jget SET]
        try {
            set columnArray [[$updatedKeyValuePairs keySet] toArray]
            set size [$columnArray length]
            for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
                set columnName [jstr [$columnArray get $i]]
                $stringBuffer append [$commonSeps jget SPACE]
                $stringBuffer append $columnName
                $stringBuffer append [my jget EQUAL_QUOTE]
                set columnValue [$updatedKeyValuePairs get $columnName]
                if {[expr {$columnValue eq {}}]} {
                    set columnValue [[my jget stringUtil] jget EMPTY_STRING]
                } else {
                }
                $stringBuffer append [my getValue $columnValue]
                $stringBuffer append [$sqlStrings jget CLOSE_QUOTE]
                if {[expr {$i < [jint [expr {$size - 1}]]}]} {
                    $stringBuffer append [$commonSeps jget COMMA]
                }
            }
            $stringBuffer append [$sqlStrings jget WHERE]
            $stringBuffer append $key
            $stringBuffer append [$sqlStrings jget EQUAL_QUOTE]
            $stringBuffer append [my getValue $value]
            $stringBuffer append [$sqlStrings jget CLOSE_QUOTE]
            set sqlStatement [jstr $stringBuffer]
            my executeSQLStatement $sqlStatement
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                ::PreLogUtil::put [string cat [my jget SUCCESS_SQL_STATEMENT] $sqlStatement] $INIT_SQL $METHOD_UPDATE_WHERE
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                ::PreLogUtil::putOE [string cat [my jget FAILED_SQL_STATEMENT] [jstr $stringBuffer]] $INIT_SQL $METHOD_UPDATE_WHERE $e
            }
        }
    }
    

    method insert {values} {
        my variable sqlStrings INSERT INIT_SQL
        set stringBuffer [::StringMaker new]
        $stringBuffer append [$sqlStrings jget INSERT_INTO]
        $stringBuffer append [my jget tableName]
        $stringBuffer append [$sqlStrings jget VALUES]
        try {
            set size [$values size]
            for {set i 0} {[expr {$i < [jint [expr {$size - 1}]]}]} {jpostincr i 1} {
                set value [my getValue [$values get $i]]
                $stringBuffer append $value
                $stringBuffer append [$sqlStrings jget SINGLE_QUOTE_COMMA_SEP]
            }
            set value [my getValue [$values get [jint [expr {[$values size] - 1}]]]]
            $stringBuffer append $value
            $stringBuffer append [my jget INSERT_END]
            set sqlStatement [jstr $stringBuffer]
            my executeSQLStatement $sqlStatement
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                ::PreLogUtil::put [string cat [my jget SUCCESS_SQL_STATEMENT] $sqlStatement] $INIT_SQL $INSERT
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                ::PreLogUtil::putOE [string cat [my jget FAILED_SQL_STATEMENT] [jstr $stringBuffer]] $INIT_SQL $INSERT $e
            }
        }
    }
    

    method getValue {value} {
        if {[[::StringValidationUtil::getInstance] isEmpty $value]} {
            return [[my jget stringUtil] jget EMPTY_STRING]
        } else {
            return $value
        }
    }
    

    method executeSQLStatement {statement} {
        my variable conn INIT_SQL commonStrings
        try {
            if {[expr {$conn eq {}}]} {
                my initialize
            }
            set stmt [$conn createStatement]
            $stmt execute $statement
            set rset [$stmt getResultSet]
            $stmt close
            return $rset
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                ::PreLogUtil::putOE [$commonStrings jget EXCEPTION] $INIT_SQL "executeSQLStatement()" $e
            }
            ::error $e
        }
    }
    

    method createConnection {} {
        my variable databaseConnectionInfoInterface conn
        try {
            if {[expr {[my jget useridAndPassword] == true}]} {
                my jset conn [::DriverManager::getConnection [$databaseConnectionInfoInterface getUrl] [my jget userid] [my jget password]]
            } else {
                my jset conn [::DriverManager::getConnection [$databaseConnectionInfoInterface getUrl]]
            }
        } on error {se jcatchOptions} {
            set se [jcaughtThrowable $se $jcatchOptions]
            ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] [my jget INIT_SQL] "createConnection()" $se
            ::error $se
        }
    }
    

    method initialize {} {
        my variable databaseConnectionInfoInterface INIT_SQL
        try {
            try {
                set jdbcDriver [$databaseConnectionInfoInterface getJdbcDriver]
                ::PreLogUtil::put [jstr [[[[[::StringMaker new] append "Loading DbConnnectionInfo: "] append [jclassname $databaseConnectionInfoInterface]] append " Driver: "] append $jdbcDriver]] $INIT_SQL "initialize()"
                [::Class::forName $jdbcDriver] newInstance
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                    ::PreLogUtil::putOE [string cat "LoadDriver Failed: " [$databaseConnectionInfoInterface getJdbcDriver]] $INIT_SQL "initialize()" $e
                }
                ::error $e
            }
            if {[expr {[expr {[my jget userid] eq {}}] && [expr {[my jget password] eq {}}]}]} {
                my jset useridAndPassword true
            }
            my createConnection
        } on error {se jcatchOptions} {
            set se [jcaughtThrowable $se $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] $INIT_SQL "initialize()" $se
            }
            ::error $se
        }
    }
    

    method getDatabaseConnectionInfoInterface {} {
        return [my jget databaseConnectionInfoInterface]
    }
}
jregisterclass {org.allbinary.business.init.InitSql} ::InitSql

namespace eval ::InitSql {
}


