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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlRow}

if {[info object isa class ::AbSqlBean]} {
    oo::define ::AbSqlBean superclass ::AbSqlRow
} else {
oo::class create ::AbSqlBean {
    superclass ::AbSqlRow
}
}

oo::define ::AbSqlBean {
    method initDefaults_AbSqlBean {} {
        my variable logUtil METHOD_GET_FIELD METHOD_IS_SUBSET_OF_ENTRY
        set logUtil {}
        set METHOD_GET_FIELD {}
        set METHOD_IS_SUBSET_OF_ENTRY {}
    }
    method initFields_AbSqlBean {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset METHOD_GET_FIELD "getField"
        my jset METHOD_IS_SUBSET_OF_ENTRY "isSubsetOfEntry"
        return
    }
    
    constructor {databaseConnectionInfoInterface} {
        my initDefaults_AbSqlBean
        next $databaseConnectionInfoInterface
        my initFields_AbSqlBean
    }
    
    method getField {args} {
        if {[llength $args] == 3} {
            lassign $args key value requestedField
        my variable logUtil METHOD_GET_FIELD
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget SELECT]
        $stringBuffer append $requestedField
        $stringBuffer append [[my jget sqlStrings] jget FROM]
        $stringBuffer append [my getTableName]
        $stringBuffer append [[my jget sqlStrings] jget WHERE]
        $stringBuffer append $key
        $stringBuffer append [[my jget sqlStrings] jget EQUAL_QUOTE]
        $stringBuffer append $value
        $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
        set sqlStatement [jstr $stringBuffer]
        try {
            set field [[my jget stringUtil] jget EMPTY_STRING]
            set rset [my executeSQLStatement $sqlStatement]
            while {[$rset next]} {
                set field [$rset getString $requestedField]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $stringBuffer delete 0 [$stringBuffer length]
                    $stringBuffer append [[my jget sqlStrings] jget SQL_STATEMENT_LABEL]
                    $stringBuffer append $sqlStatement
                    $stringBuffer append [[my jget sqlStrings] jget FIELD_VALUE]
                    $stringBuffer append $field
                    $logUtil putF [jstr $stringBuffer] [self] $METHOD_GET_FIELD
                }
                return $field
            }
            return {}
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [string cat [jstr [my jget FAILED_SQL_STATEMENT]] $sqlStatement] [self] $METHOD_GET_FIELD $e
            }
            return [string cat [jstr [my jget FAILED_SQL_STATEMENT]] $sqlStatement]
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args keysAndValues requestedField
        my variable logUtil METHOD_GET_FIELD
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget SELECT]
        $stringBuffer append $requestedField
        $stringBuffer append [[my jget sqlStrings] jget FROM]
        $stringBuffer append [my getTableName]
        $stringBuffer append [[my jget sqlStrings] jget WHERE]
        try {
            set field [[my jget stringUtil] jget EMPTY_STRING]
            set set [$keysAndValues keySet]
            set keyArray [$set toArray]
            set size [$keyArray length]
            set key {}
            set value {}
            for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
                set key [$keyArray get $i]
                set value [jstringfrom [$keysAndValues get $key]]
                $stringBuffer append $key
                $stringBuffer append [[my jget sqlStrings] jget EQUAL_QUOTE]
                $stringBuffer append $value
                $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
                if {[expr {$i < [jint [expr {$size - 1}]]}]} {
                    $stringBuffer append [[my jget sqlStrings] jget AND]
                }
            }
            set sqlStatement [jstr $stringBuffer]
            set rset [my executeSQLStatement $sqlStatement]
            while {[$rset next]} {
                set field [$rset getString $requestedField]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $stringBuffer delete 0 [$stringBuffer length]
                    $stringBuffer append [[my jget sqlStrings] jget SQL_STATEMENT_LABEL]
                    $stringBuffer append $sqlStatement
                    $stringBuffer append [[my jget sqlStrings] jget FIELD_VALUE]
                    $stringBuffer append $field
                    $logUtil putF [jstr $stringBuffer] [self] $METHOD_GET_FIELD
                }
                return $field
            }
            return {}
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set sqlStatement [jstr $stringBuffer]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [string cat [jstr [my jget FAILED_SQL_STATEMENT]] $sqlStatement] [self] $METHOD_GET_FIELD $e
            }
            return [string cat [jstr [my jget FAILED_SQL_STATEMENT]] $sqlStatement]
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method isSubsetOfEntry {key value columnsAndValues} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget SELECT]
        try {
            set keyArray [[$columnsAndValues keySet] toArray]
            set size [$keyArray length]
            $stringBuffer append [[my jget commonSeps] jget SPACE]
            $stringBuffer append $key
            for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
                $stringBuffer append [[my jget commonSeps] jget SPACE]
                $stringBuffer append [jstr [$keyArray get $i]]
            }
            $stringBuffer append [[my jget sqlStrings] jget FROM]
            $stringBuffer append [my getTableName]
            $stringBuffer append [[my jget sqlStrings] jget WHERE]
            $stringBuffer append $key
            $stringBuffer append [[my jget sqlStrings] jget EQUAL_QUOTE]
            $stringBuffer append $value
            $stringBuffer append [[my jget sqlStrings] jget CLOSE_QUOTE]
            set sqlStatement [jstr $stringBuffer]
            set rset [my executeSQLStatement $sqlStatement]
            set columnName {}
            set field {}
            while {[$rset next]} {
                set keyArray2 [[$columnsAndValues keySet] toArray]
                set size2 [$keyArray2 length]
                for {set i 0} {[expr {$i < $size2}]} {jpostincr i 1} {
                    set columnName [jstr [$keyArray2 get $i]]
                    set field [jstr [$rset getObject $columnName]]
                    if {[expr {[jcompareto $field [$columnsAndValues get $columnName]] != 0}]} {
                        return [::GLOBALS2::staticGet_NOTASUBSET]
                    }
                }
            }
            if {[expr {[$rset getRow] != 1}]} {
                return [::GLOBALS2::staticGet_NOTASUBSET]
            } else {
                return [::GLOBALS2::staticGet_ISASUBSET]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set sqlStatement [jstr $stringBuffer]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                [my jget logUtil] put [string cat [jstr [my jget FAILED_SQL_STATEMENT]] $sqlStatement] [self] [my jget METHOD_IS_SUBSET_OF_ENTRY] $e
            }
            return [string cat [jstr [my jget FAILED_SQL_STATEMENT]] $sqlStatement]
        }
    }
}
jregisterclass {org.allbinary.logic.communication.sql.AbSqlBean} ::AbSqlBean

namespace eval ::AbSqlBean {
}


