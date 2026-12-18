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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlTable}

if {[info object isa class ::AbSqlColumn]} {
    oo::define ::AbSqlColumn superclass ::AbSqlTable
} else {
oo::class create ::AbSqlColumn {
    superclass ::AbSqlTable
}
}

oo::define ::AbSqlColumn {
    method initDefaults_AbSqlColumn {} {
        my variable logUtil LARGEST_INT_VALUE_IN_COLUMN METHOD_GET_LARGETS_INTEGER_IN_COLUMN METHOD_GET_COLUMN METHOD_GET_COLUMN_WHERE INVALID_RESULT
        set logUtil {}
        set LARGEST_INT_VALUE_IN_COLUMN {}
        set METHOD_GET_LARGETS_INTEGER_IN_COLUMN {}
        set METHOD_GET_COLUMN {}
        set METHOD_GET_COLUMN_WHERE {}
        set INVALID_RESULT {}
    }
    method initFields_AbSqlColumn {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset LARGEST_INT_VALUE_IN_COLUMN "\nLargest Int Value in column: "
        my jset METHOD_GET_LARGETS_INTEGER_IN_COLUMN "getLargestIntegerInColumn"
        my jset METHOD_GET_COLUMN "getColumn"
        my jset METHOD_GET_COLUMN_WHERE "getColumnWhere"
        my jset INVALID_RESULT "-1"
        return
    }
    
    constructor {databaseConnectionInfoInterface} {
        my initDefaults_AbSqlColumn
        next $databaseConnectionInfoInterface
        my initFields_AbSqlColumn
    }
    

    method getLargestIntegerInColumnWhere {columnName key value} {
        my variable logUtil METHOD_GET_LARGETS_INTEGER_IN_COLUMN
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget SELECT]
        $stringBuffer append $columnName
        $stringBuffer append [[my jget sqlStrings] jget FROM]
        $stringBuffer append [my getTableName]
        $stringBuffer append [[my jget sqlStrings] jget WHERE]
        $stringBuffer append $key
        $stringBuffer append [[my jget sqlStrings] jget EQUAL_QUOTE]
        $stringBuffer append $value
        $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
        set sqlStatement [jstr $stringBuffer]
        try {
            set largest 0
            set rset [my executeSQLStatement $sqlStatement]
            while {[$rset next]} {
                set intValue [$rset getInt $columnName]
                if {[expr {$intValue > $largest}]} {
                    set largest $intValue
                }
            }
            set largestAsString [jstr $largest]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append [[my jget sqlStrings] jget SQL_STATEMENT_LABEL]
                $stringBuffer append $sqlStatement
                $stringBuffer append [my jget LARGEST_INT_VALUE_IN_COLUMN]
                $stringBuffer append $largestAsString
                $logUtil putF [jstr $stringBuffer] [self] $METHOD_GET_LARGETS_INTEGER_IN_COLUMN
            }
            return $largestAsString
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [string cat [jstr [my jget FAILED_SQL_STATEMENT]] $sqlStatement] [self] $METHOD_GET_LARGETS_INTEGER_IN_COLUMN $e
            }
            return [my jget INVALID_RESULT]
        }
    }
    

    method getColumn {columnName} {
        my variable logUtil METHOD_GET_COLUMN
        set column [::BasicArrayListD new]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget SELECT]
        $stringBuffer append $columnName
        $stringBuffer append [[my jget sqlStrings] jget FROM]
        $stringBuffer append [my getTableName]
        set sqlStatement [jstr $stringBuffer]
        try {
            set rset [my executeSQLStatement $sqlStatement]
            while {[$rset next]} {
                set field [jstr [$rset getObject $columnName]]
                $column add $field
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append [[my jget sqlStrings] jget SQL_STATEMENT_LABEL]
                $stringBuffer append $sqlStatement
                $stringBuffer append [[my jget sqlStrings] jget COLUMN_VALUE]
                $stringBuffer append [jstr $column]
                $logUtil putF [jstr $stringBuffer] [self] $METHOD_GET_COLUMN
            }
            return $column
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [string cat [jstr [my jget FAILED_SQL_STATEMENT]] $sqlStatement] [self] $METHOD_GET_COLUMN $e
            }
            return $column
        }
    }
    

    method getColumnWhere {columnName key value} {
        my variable logUtil METHOD_GET_COLUMN_WHERE
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget SELECT]
        $stringBuffer append $columnName
        $stringBuffer append [[my jget sqlStrings] jget FROM]
        $stringBuffer append [my getTableName]
        $stringBuffer append [[my jget sqlStrings] jget WHERE]
        $stringBuffer append $key
        $stringBuffer append [[my jget sqlStrings] jget EQUAL_QUOTE]
        $stringBuffer append $value
        $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
        set sqlStatement [jstr $stringBuffer]
        set column [::BasicArrayListD new]
        set rset {}
        set field {}
        try {
            set rset [my executeSQLStatement $sqlStatement]
            while {[$rset next]} {
                set field [jstr [$rset getObject $columnName]]
                $column add $field
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append [[my jget sqlStrings] jget SQL_STATEMENT_LABEL]
                $stringBuffer append $sqlStatement
                $stringBuffer append [[my jget sqlStrings] jget COLUMN_VALUE]
                $stringBuffer append [jstr $column]
                $logUtil putF [jstr $stringBuffer] [self] $METHOD_GET_COLUMN_WHERE
            }
            return $column
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [string cat [jstr [my jget FAILED_SQL_STATEMENT]] $sqlStatement] [self] $METHOD_GET_COLUMN_WHERE $e
            }
            return $column
        }
    }
}
jregisterclass {org.allbinary.logic.communication.sql.AbSqlColumn} ::AbSqlColumn

namespace eval ::AbSqlColumn {
}


