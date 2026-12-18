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
# package org.allbinary.data.tables.user.quoterequest
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::QuoteRequestEntity]} {
    oo::define ::QuoteRequestEntity superclass ::AbSqlBean
} else {
oo::class create ::QuoteRequestEntity {
    superclass ::AbSqlBean
}
}

oo::define ::QuoteRequestEntity {
    method initDefaults_QuoteRequestEntity {} {
        my variable logUtil tableName
        set logUtil {}
        set tableName {}
    }
    method initFields_QuoteRequestEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "quoterequest"
        return
    }
    
    constructor {} {
        my initDefaults_QuoteRequestEntity
        next [::UserDbInitInfo new]
        my initFields_QuoteRequestEntity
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
    
    method get {args} {
        if {[llength $args] == 2} {
            lassign $args userName id
        set row [[::StdUtil::getInstance] createHashMap]
        $row put [::UserData::staticGet_USERNAME] $userName
        $row put [[::QuoteRequestData::getInstance] jget ID] [jstr $id]
        set quoteRequestHashMap [my [jsupermethod [self class] getRow] $row]
        if {[expr {$quoteRequestHashMap ne {}}]} {
            return [::QuoteRequest new $quoteRequestHashMap]
        } else {
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    

    method getIds {userName} {
        return [my [jsupermethod [self class] getColumnWhere] [[::QuoteRequestData::getInstance] jget ID] [::UserData::staticGet_USERNAME] $userName]
    }
    
    method deleteWhere {args} {
        if {[llength $args] == 2} {
            lassign $args key value
        my variable logUtil
        try {
            my [jsupermethod [self class] deleteWhere] $key $value
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "deleteWhere"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "deleteWhere" $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method createTableStatement {} {
        set quoteRequestData [::QuoteRequestData::getInstance]
        set stringBuffer [::StringMaker new]
        [[$stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]] append [my jget tableName]] append [[my jget sqlStrings] jget START]
        [$stringBuffer append [$quoteRequestData jget ID]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [::UserData::staticGet_USERNAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$quoteRequestData jget PROJECT_INFO]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [$quoteRequestData jget CUSTOMER_COMMENTS]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [$quoteRequestData jget BUDGET]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [$quoteRequestData jget TIMEFRAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [$quoteRequestData jget COMMENTS]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [[::EntryData::getInstance] jget TIMECREATED]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [[::EntryData::getInstance] jget LASTMODIFIED]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [[my jget sqlStrings] jget PRIMARY_KEY]
        $stringBuffer append [$quoteRequestData jget ID]
        $stringBuffer append [[my jget sqlStrings] jget END]
        return [jstr $stringBuffer]
    }
    
    method createTable {args} {
        if {[llength $args] == 0} {
        return [my [jsupermethod [self class] createTable] [my createTableStatement]]
            return
        }
        return [next {*}$args]
    }
    

    method dropTable {} {
        set result [jstringfrom [my [jsupermethod [self class] dropTable]]]
        return $result
    }
    

    method update {userName updatedValues} {
        my [jsupermethod [self class] updateWhere] [::UserData::staticGet_USERNAME] $userName $updatedValues
    }
}
jregisterclass {org.allbinary.data.tables.user.quoterequest.QuoteRequestEntity} ::QuoteRequestEntity {::QuoteRequestEntityInterface}

namespace eval ::QuoteRequestEntity {
}


