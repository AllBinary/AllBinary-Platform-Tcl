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
# package org.allbinary.data.tables.context.module.storefronts
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::StoreFrontsEntity]} {
    oo::define ::StoreFrontsEntity superclass ::AbSqlBean
} else {
oo::class create ::StoreFrontsEntity {
    superclass ::AbSqlBean
}
}

oo::define ::StoreFrontsEntity {
    method initDefaults_StoreFrontsEntity {} {
        my variable logUtil tableName
        set logUtil {}
        set tableName {}
    }
    method initFields_StoreFrontsEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "storefronts"
        return
    }
    
    constructor {} {
        my initDefaults_StoreFrontsEntity
        next [::UserDbInitInfo new]
        my initFields_StoreFrontsEntity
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
    

    method getStoreFrontInterface {name} {
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        $keysAndValues put [[::StoreFrontData::getInstance] jget NAME] $name
        set storeHashMap [my [jsupermethod [self class] getRow] $keysAndValues]
        if {[expr {$storeHashMap ne {}}]} {
            return [::StoreFront new $storeHashMap]
        } else {
            return [::StoreFront new]
        }
    }
    

    method getStoreFrontNames {} {
        set storeFrontNames [my [jsupermethod [self class] getColumn] [[::StoreFrontData::getInstance] jget NAME]]
        return $storeFrontNames
    }
    

    method update {updatedValues} {
        my [jsupermethod [self class] updateWhere] [[::StoreFrontData::getInstance] jget NAME] [$updatedValues get [[::StoreFrontData::getInstance] jget NAME]] $updatedValues
    }
    

    method createTableStatement {} {
        set storeFrontData [::StoreFrontData::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]
        $stringBuffer append [my jget tableName]
        $stringBuffer append [[my jget sqlStrings] jget START]
        $stringBuffer append [$storeFrontData jget NAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget SIXTY_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget HOMEHOSTNAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget HOMEHOSTNAMEPATH]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget HOSTNAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget HOSTNAMEPATH]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget TESTHOMEHOSTNAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget TESTHOMEHOSTNAMEPATH]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget TESTHOSTNAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget TESTHOSTNAMEPATH]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget IMAGEPATH]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget STATICPATH]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget CATEGORYPATH]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget INVENTORYCONTROL]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget CONFIGURATION]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [$storeFrontData jget SUBSTORES]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget TAGLOCATION]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget PACKAGELOCATION]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget FTP]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget FTPPATH]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget FTPUSERNAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget FTPPASSWORD]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget TESTFTP]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget TESTFTPPATH]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget TESTFTPUSERNAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$storeFrontData jget TESTFTPPASSWORD]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [[::EntryData::getInstance] jget TIMECREATED]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [[[::EntryData::getInstance] getInstance] jget LASTMODIFIED]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [[my jget sqlStrings] jget PRIMARY_KEY]
        $stringBuffer append [$storeFrontData jget NAME]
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
        return [my [jsupermethod [self class] dropTable]]
    }
}
jregisterclass {org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity} ::StoreFrontsEntity {::StoreFrontsEntityInterface}

namespace eval ::StoreFrontsEntity {
}


