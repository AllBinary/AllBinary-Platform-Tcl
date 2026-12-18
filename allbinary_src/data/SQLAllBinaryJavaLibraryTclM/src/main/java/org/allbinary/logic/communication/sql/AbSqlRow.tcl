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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlColumn}

if {[info object isa class ::AbSqlRow]} {
    oo::define ::AbSqlRow superclass ::AbSqlColumn
} else {
oo::class create ::AbSqlRow {
    superclass ::AbSqlColumn
}
}

oo::define ::AbSqlRow {
    method initDefaults_AbSqlRow {} {
        my variable logUtil EQUAL_QUOTE ESCAPE_QUOTES GET_ROW METHOD_GET_ROW METHOD_GET_ROWS METHOD_GET_ALL_ROWS METHOD_UPDATE_WHERE METHOD_GET_ROWS_WHERE_BETWEEN METHOD_DELETE_WHERE ROW_VALUE_LABEL ROW_VALUES_LABEL NO_RESULTS_IN_RESULT_SET COLUMN_NAME_LABEL INSERT_END
        set logUtil {}
        set EQUAL_QUOTE {}
        set ESCAPE_QUOTES {}
        set GET_ROW {}
        set METHOD_GET_ROW {}
        set METHOD_GET_ROWS {}
        set METHOD_GET_ALL_ROWS {}
        set METHOD_UPDATE_WHERE {}
        set METHOD_GET_ROWS_WHERE_BETWEEN {}
        set METHOD_DELETE_WHERE {}
        set ROW_VALUE_LABEL {}
        set ROW_VALUES_LABEL {}
        set NO_RESULTS_IN_RESULT_SET {}
        set COLUMN_NAME_LABEL {}
        set INSERT_END {}
    }
    method initFields_AbSqlRow {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset EQUAL_QUOTE "=\""
        my jset ESCAPE_QUOTES "\\\""
        my jset GET_ROW "Row Value: "
        my jset METHOD_GET_ROW "getRow()"
        my jset METHOD_GET_ROWS "getRows()"
        my jset METHOD_GET_ALL_ROWS "getAllRows()"
        my jset METHOD_UPDATE_WHERE "updateWhere()"
        my jset METHOD_GET_ROWS_WHERE_BETWEEN "getRowsWhereBetween()"
        my jset METHOD_DELETE_WHERE "deleteWhere()"
        my jset ROW_VALUE_LABEL "Row Value: "
        my jset ROW_VALUES_LABEL "Row Values: "
        my jset NO_RESULTS_IN_RESULT_SET "No Results in ResultSet"
        my jset COLUMN_NAME_LABEL "columnName: "
        my jset INSERT_END "')"
        return
    }
    
    constructor {databaseConnectionInfoInterface} {
        my initDefaults_AbSqlRow
        next $databaseConnectionInfoInterface
        my initFields_AbSqlRow
    }
    

    method getValue {value} {
        if {[[::StringValidationUtil::getInstance] isEmpty $value]} {
            return [[my jget stringUtil] jget EMPTY_STRING]
        } else {
            return $value
        }
    }
    
    method updateWhere {args} {
        if {[llength $args] == 3} {
            lassign $args key value updatedKeyValuePairs
        my variable logUtil METHOD_UPDATE_WHERE
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget UPDATE]
        $stringBuffer append [my getTableName]
        $stringBuffer append [[my jget sqlStrings] jget SET]
        try {
            set keyArray [[$updatedKeyValuePairs keySet] toArray]
            set size [$keyArray length]
            for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
                set columnName [jstr [$keyArray get $i]]
                $stringBuffer append [[my jget commonSeps] jget SPACE]
                $stringBuffer append $columnName
                $stringBuffer append [my jget EQUAL_QUOTE]
                set columnValue [$updatedKeyValuePairs get $columnName]
                if {[expr {$columnValue eq {}}]} {
                    set columnValue [[my jget stringUtil] jget EMPTY_STRING]
                } else {
                    set columnValue [[::Replace new [[my jget sqlStrings] jget CLOSE_QUOTE] [my jget ESCAPE_QUOTES]] all $columnValue]
                }
                $stringBuffer append [my getValue $columnValue]
                $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
                if {[expr {$i < [jint [expr {$size - 1}]]}]} {
                    $stringBuffer append [[my jget commonSeps] jget COMMA]
                }
            }
            $stringBuffer append [[my jget sqlStrings] jget WHERE]
            $stringBuffer append $key
            $stringBuffer append [[my jget sqlStrings] jget EQUAL_QUOTE]
            $stringBuffer append [my getValue $value]
            $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
            set sqlStatement [jstr $stringBuffer]
            my executeSQLStatement $sqlStatement
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat [jstr [my jget SUCCESS_SQL_STATEMENT]] $sqlStatement] [self] $METHOD_UPDATE_WHERE
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [expr {[my jget FAILED_SQL_STATEMENT] + $stringBuffer}] [self] $METHOD_UPDATE_WHERE $e
            }
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args whereKeyValuePairs updatedKeyValuePairs
        my variable logUtil METHOD_UPDATE_WHERE
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget UPDATE]
        $stringBuffer append [my getTableName]
        $stringBuffer append [[my jget sqlStrings] jget SET]
        try {
            set keyArray [[$updatedKeyValuePairs keySet] toArray]
            set size [$keyArray length]
            for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
                set columnName [jstr [$keyArray get $i]]
                $stringBuffer append [[my jget commonSeps] jget SPACE]
                $stringBuffer append $columnName
                $stringBuffer append [my jget EQUAL_QUOTE]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $logUtil putF [string cat [my jget COLUMN_NAME_LABEL] $columnName] [self] $METHOD_UPDATE_WHERE
                }
                set columnValue [$updatedKeyValuePairs get $columnName]
                if {[expr {$columnValue eq {}}]} {
                    set columnValue [[my jget stringUtil] jget EMPTY_STRING]
                } else {
                    set columnValue [[::Replace new [[my jget sqlStrings] jget CLOSE_QUOTE] [my jget ESCAPE_QUOTES]] all $columnValue]
                }
                $stringBuffer append [my getValue $columnValue]
                $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
                if {[expr {$i < [jint [expr {$size - 1}]]}]} {
                    $stringBuffer append [[my jget commonSeps] jget COMMA]
                }
            }
            $stringBuffer append [[my jget sqlStrings] jget WHERE]
            set set [$whereKeyValuePairs keySet]
            set keyArray2 [$set toArray]
            set size2 [$keyArray2 length]
            for {set i 0} {[expr {$i < $size2}]} {jpostincr i 1} {
                set key [$keyArray2 get $i]
                set value [$whereKeyValuePairs get $key]
                if {1} {
                    $stringBuffer append $key
                    $stringBuffer append [[my jget sqlStrings] jget EQUAL_QUOTE]
                    $stringBuffer append [my getValue $value]
                    $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
                    if {[expr {$i < [jint [expr {$size2 - 1}]]}]} {
                        $stringBuffer append [[my jget sqlStrings] jget AND]
                    }
                }
            }
            set sqlStatement [jstr $stringBuffer]
            my executeSQLStatement $sqlStatement
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat [jstr [my jget SUCCESS_SQL_STATEMENT]] $sqlStatement] [self] $METHOD_UPDATE_WHERE
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [expr {[my jget FAILED_SQL_STATEMENT] + $stringBuffer}] [self] $METHOD_UPDATE_WHERE $e
            }
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    
    
    method deleteWhere {args} {
        if {[llength $args] == 2} {
            lassign $args key value
        my variable logUtil METHOD_DELETE_WHERE
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget DELETE]
        $stringBuffer append [[my jget sqlStrings] jget FROM]
        $stringBuffer append [my getTableName]
        $stringBuffer append [[my jget sqlStrings] jget WHERE]
        $stringBuffer append $key
        $stringBuffer append [[my jget sqlStrings] jget EQUAL_QUOTE]
        $stringBuffer append $value
        $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
        try {
            set sqlStatement [jstr $stringBuffer]
            my executeSQLStatement $sqlStatement
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat [jstr [my jget SUCCESS_SQL_STATEMENT]] $sqlStatement] [self] $METHOD_DELETE_WHERE
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [string cat [jstr [my jget FAILED_SQL_STATEMENT]] [jstr $stringBuffer]] [self] $METHOD_DELETE_WHERE $e
            }
        }
            return
        }
        if {[llength $args] == 1} {
            lassign $args keysAndValues
        my variable logUtil METHOD_DELETE_WHERE
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget DELETE]
        $stringBuffer append [[my jget sqlStrings] jget FROM]
        $stringBuffer append [my getTableName]
        $stringBuffer append [[my jget sqlStrings] jget WHERE]
        try {
            set set [$keysAndValues keySet]
            set keyArray [$set toArray]
            set size [$keyArray length]
            for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
                set key [$keyArray get $i]
                set value [jstringfrom [$keysAndValues get $key]]
                $stringBuffer append $key
                $stringBuffer append [[my jget sqlStrings] jget EQUAL_QUOTE]
                $stringBuffer append [my getValue $value]
                $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
                if {[expr {$i < [jint [expr {$size - 1}]]}]} {
                    $stringBuffer append [[my jget sqlStrings] jget AND]
                }
            }
            set sqlStatement [jstr $stringBuffer]
            my executeSQLStatement $sqlStatement
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat [jstr [my jget SUCCESS_SQL_STATEMENT]] $sqlStatement] [self] $METHOD_DELETE_WHERE
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [string cat [jstr [my jget FAILED_SQL_STATEMENT]] [jstr $stringBuffer]] [self] $METHOD_DELETE_WHERE $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method insert {values} {
        my variable logUtil
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget INSERT_INTO]
        $stringBuffer append [my getTableName]
        $stringBuffer append [[my jget sqlStrings] jget VALUES]
        try {
            for {set i 0} {[expr {$i < [jint [expr {[$values size] - 1}]]}]} {jpostincr i 1} {
                set value [my getValue [$values get $i]]
                set value [[::Replace new [[my jget sqlStrings] jget ESCAPE] [[my jget sqlStrings] jget DOUBLE_ESCAPE]] all $value]
                $stringBuffer append $value
                $stringBuffer append [[my jget sqlStrings] jget SINGLE_QUOTE_COMMA_SEP]
            }
            set value [my getValue [$values get [jint [expr {[$values size] - 1}]]]]
            set value [[::Replace new [[my jget sqlStrings] jget ESCAPE] [[my jget sqlStrings] jget DOUBLE_ESCAPE]] all $value]
            $stringBuffer append $value
            $stringBuffer append [my jget INSERT_END]
            set sqlStatement [jstr $stringBuffer]
            my executeSQLStatement $sqlStatement
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat [jstr [my jget SUCCESS_SQL_STATEMENT]] $sqlStatement] [self] [my jget INSERT]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [string cat [jstr [my jget FAILED_SQL_STATEMENT]] [jstr $stringBuffer]] [self] [my jget INSERT] $e
            }
        }
    }
    

    method getRow {keysAndValues} {
        my variable logUtil METHOD_GET_ROW
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget SELECT_ALL_FROM]
        $stringBuffer append [my getTableName]
        $stringBuffer append [[my jget sqlStrings] jget WHERE]
        try {
            set result {}
            set set [$keysAndValues keySet]
            set keyArray [$set toArray]
            set size [$keyArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set key [$keyArray get $index]
                set value [jstringfrom [$keysAndValues get $key]]
                $stringBuffer append $key
                $stringBuffer append [[my jget sqlStrings] jget EQUAL_QUOTE]
                $stringBuffer append [my getValue $value]
                $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
                if {[expr {$index < [jint [expr {$size - 1}]]}]} {
                    $stringBuffer append [[my jget sqlStrings] jget AND]
                }
            }
            set sqlStatement [jstr $stringBuffer]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat [[my jget sqlStrings] jget SQL_STATEMENT_LABEL] $sqlStatement] [self] $METHOD_GET_ROW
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
                    $logUtil putF [string cat [my jget ROW_VALUE_LABEL] [jstr $result]] [self] $METHOD_GET_ROW
                }
                return $result
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil putF [my jget NO_RESULTS_IN_RESULT_SET] [self] $METHOD_GET_ROW
            }
            return {}
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [expr {[my jget FAILED_SQL_STATEMENT] + $stringBuffer}] [self] $METHOD_GET_ROW $e
            }
            return {}
        }
    }
    
    method getRows {args} {
        if {[llength $args] == 1} {
            lassign $args keysAndValues
        return [my getRows $keysAndValues [[::StringUtil::getInstance] jget EMPTY_STRING]]
            return
        }
        if {[llength $args] == 2} {
            lassign $args keysAndValues more
        my variable logUtil METHOD_GET_ROWS
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget SELECT_ALL_FROM]
        $stringBuffer append [my getTableName]
        $stringBuffer append [[my jget sqlStrings] jget WHERE]
        try {
            set rows [::BasicArrayListD new]
            set set [$keysAndValues keySet]
            set keyArray [$set toArray]
            set size [$keyArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set key [$keyArray get $index]
                set value [jstringfrom [$keysAndValues get $key]]
                $stringBuffer append $key
                $stringBuffer append [[my jget sqlStrings] jget EQUAL_QUOTE]
                $stringBuffer append [my getValue $value]
                $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
                if {[expr {$index < [jint [expr {$size - 1}]]}]} {
                    $stringBuffer append [[my jget sqlStrings] jget AND]
                }
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat [[my jget sqlStrings] jget SQL_STATEMENT_LABEL] [jstr $stringBuffer]] [self] $METHOD_GET_ROWS
            }
            $stringBuffer append $more
            set sqlStatement [jstr $stringBuffer]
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
                set resultAsString [jstr $result]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $logUtil putF [string cat [my jget GET_ROW] $resultAsString] [self] $METHOD_GET_ROWS
                }
                $rows add $result
            }
            return $rows
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [expr {[my jget FAILED_SQL_STATEMENT] + $stringBuffer}] [self] $METHOD_GET_ROWS $e
            }
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method getAllRows {} {
        my variable logUtil METHOD_GET_ALL_ROWS
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget SELECT_ALL_FROM]
        $stringBuffer append [my getTableName]
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat [[my jget sqlStrings] jget SQL_STATEMENT_LABEL] [jstr $stringBuffer]] [self] $METHOD_GET_ALL_ROWS
            }
            set rows [::BasicArrayListD new]
            set sqlStatement [jstr $stringBuffer]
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
                    $logUtil putF [string cat [my jget ROW_VALUES_LABEL] [jstr $result]] [self] $METHOD_GET_ALL_ROWS
                }
                $rows add $result
            }
            return $rows
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [expr {[my jget FAILED_SQL_STATEMENT] + $stringBuffer}] [self] $METHOD_GET_ALL_ROWS $e
            }
            return {}
        }
    }
    
    method getRowsWhereBetween {args} {
        if {[llength $args] == 4} {
            lassign $args whereKeyValuePairs betweenColumn smallest largest
        my variable logUtil METHOD_GET_ROWS_WHERE_BETWEEN
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget SELECT_ALL_FROM]
        $stringBuffer append [my getTableName]
        try {
            set rows [::BasicArrayListD new]
            $stringBuffer append [[my jget sqlStrings] jget WHERE]
            set set [$whereKeyValuePairs keySet]
            set key {}
            set value {}
            set keyArray [$set toArray]
            set size [$keyArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set key [$keyArray get $index]
                set value [$whereKeyValuePairs get $key]
                $stringBuffer append $key
                $stringBuffer append [[my jget sqlStrings] jget EQUAL_QUOTE]
                $stringBuffer append [my getValue $value]
                $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
                $stringBuffer append [[my jget sqlStrings] jget AND]
            }
            $stringBuffer append $betweenColumn
            $stringBuffer append [[my jget sqlStrings] jget MORE_THAN_QUOTE]
            $stringBuffer append $smallest
            $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
            $stringBuffer append [[my jget sqlStrings] jget AND]
            $stringBuffer append $betweenColumn
            $stringBuffer append [[my jget sqlStrings] jget LESS_THAN_QUOTE]
            $stringBuffer append $largest
            $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
            set sqlStatement [jstr $stringBuffer]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat [[my jget sqlStrings] jget SQL_STATEMENT_LABEL] $sqlStatement] [self] $METHOD_GET_ROWS_WHERE_BETWEEN
            }
            set rset [my executeSQLStatement $sqlStatement]
            set resultSetMetaData [$rset getMetaData]
            set result {}
            set columnNames {}
            set columnCount 0
            set columnName {}
            set field {}
            while {[$rset next]} {
                set result [[my jget stdUtil] createHashMap]
                set columnNames [::BasicArrayListD new]
                set columnCount [$resultSetMetaData getColumnCount]
                for {set index 1} {[expr {$index <= $columnCount}]} {jpostincr index 1} {
                    set columnName [$resultSetMetaData getColumnName $index]
                    set field [$rset getString $columnName]
                    $result put $columnName $field
                }
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $logUtil putF [string cat [my jget ROW_VALUE_LABEL] [jstr $result]] [self] $METHOD_GET_ROWS_WHERE_BETWEEN
                }
                $rows add $result
            }
            return $rows
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [expr {[my jget FAILED_SQL_STATEMENT] + $stringBuffer}] [self] $METHOD_GET_ROWS_WHERE_BETWEEN $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 3} {
            lassign $args betweenColumn smallest largest
        my variable logUtil METHOD_GET_ROWS_WHERE_BETWEEN
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget SELECT_ALL_FROM]
        $stringBuffer append [my getTableName]
        try {
            set rows [::BasicArrayListD new]
            $stringBuffer append [[my jget sqlStrings] jget WHERE]
            $stringBuffer append $betweenColumn
            $stringBuffer append [[my jget sqlStrings] jget MORE_THAN_QUOTE]
            $stringBuffer append $smallest
            $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
            $stringBuffer append [[my jget sqlStrings] jget AND]
            $stringBuffer append $betweenColumn
            $stringBuffer append [[my jget sqlStrings] jget LESS_THAN_QUOTE]
            $stringBuffer append $largest
            $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
            set sqlStatement [jstr $stringBuffer]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat [[my jget sqlStrings] jget SQL_STATEMENT_LABEL] $sqlStatement] [self] $METHOD_GET_ROWS_WHERE_BETWEEN
            }
            set rset [my executeSQLStatement $sqlStatement]
            set resultSetMetaData [$rset getMetaData]
            set columnName {}
            set field {}
            set result {}
            set columnNames {}
            set columnCount 0
            while {[$rset next]} {
                set result [[my jget stdUtil] createHashMap]
                set columnNames [::BasicArrayListD new]
                set columnCount [$resultSetMetaData getColumnCount]
                for {set index 1} {[expr {$index <= $columnCount}]} {jpostincr index 1} {
                    set columnName [$resultSetMetaData getColumnName $index]
                    set field [$rset getString $columnName]
                    $result put $columnName $field
                }
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $logUtil putF [string cat [my jget ROW_VALUE_LABEL] [jstr $result]] [self] $METHOD_GET_ROWS_WHERE_BETWEEN
                }
                $rows add $result
            }
            return $rows
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [expr {[my jget FAILED_SQL_STATEMENT] + $stringBuffer}] [self] $METHOD_GET_ROWS_WHERE_BETWEEN $e
            }
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.logic.communication.sql.AbSqlRow} ::AbSqlRow

namespace eval ::AbSqlRow {
}


