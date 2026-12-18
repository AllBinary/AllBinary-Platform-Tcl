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
# package org.allbinary.data.tables.workflow
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::WorkFlowEntity]} {
    oo::define ::WorkFlowEntity superclass ::AbSqlBean
} else {
oo::class create ::WorkFlowEntity {
    superclass ::AbSqlBean
}
}

oo::define ::WorkFlowEntity {
    method initDefaults_WorkFlowEntity {} {
        my variable logUtil abeClientInformation tableName METHOD_GET METHOD_UPDATE
        set logUtil {}
        set abeClientInformation {}
        set tableName {}
        set METHOD_GET {}
        set METHOD_UPDATE {}
    }
    method initFields_WorkFlowEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        my jset tableName "workflows"
        my jset METHOD_GET "get()"
        my jset METHOD_UPDATE "update"
        return
    }
    
    constructor {} {
        my initDefaults_WorkFlowEntity
        next [::UserDbInitInfo new]
        my initFields_WorkFlowEntity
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
    

    method delete {name storeName} {
        my variable logUtil
        try {
            set keysAndValues [[::StdUtil::getInstance] createHashMap]
            $keysAndValues put [[::WorkFlowData::getInstance] jget NAME] $name
            $keysAndValues put [[::StoreFrontData::getInstance] jget NAME] $storeName
            my [jsupermethod [self class] deleteWhere] $keysAndValues
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] [[my jget commonStrings] jget delete]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] [[my jget commonStrings] jget delete] $e
            }
        }
    }
    
    method get {args} {
        if {[llength $args] == 2} {
            lassign $args name storeName
        my variable logUtil METHOD_GET
        try {
            set keysAndValues [[::StdUtil::getInstance] createHashMap]
            $keysAndValues put [[::WorkFlowData::getInstance] jget NAME] $name
            $keysAndValues put [[::StoreFrontData::getInstance] jget NAME] $storeName
            set hashMap [my [jsupermethod [self class] getRow] $keysAndValues]
            return [[::DbWorkFlowFactory::getInstance] getInstance [my jget abeClientInformation] $hashMap]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] $METHOD_GET $e
            }
            ::error $e
        }
            return
        }
        if {[llength $args] == 1} {
            lassign $args storeName
        try {
            set workFlowsVector [::BasicArrayListD new]
            set keysAndValues [[::StdUtil::getInstance] createHashMap]
            $keysAndValues put [[::StoreFrontData::getInstance] jget NAME] $storeName
            set hashMapVector [my [jsupermethod [self class] getRows] $keysAndValues]
            set size [$hashMapVector size]
            for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
                set workFlowHashMap [$hashMapVector get $i]
                if {[expr {$workFlowHashMap ne {}}]} {
                    $workFlowsVector add [[::DbWorkFlowFactory::getInstance] getInstance [my jget abeClientInformation] $workFlowHashMap]
                }
            }
            return $workFlowsVector
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] [my jget METHOD_GET] $e
            }
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method update {updatedValues} {
        try {
            set wherekeysAndValues [[::StdUtil::getInstance] createHashMap]
            $wherekeysAndValues put [[::WorkFlowData::getInstance] jget NAME] [$updatedValues get [[::WorkFlowData::getInstance] jget NAME]]
            $wherekeysAndValues put [[::StoreFrontData::getInstance] jget NAME] [$updatedValues get [[::StoreFrontData::getInstance] jget NAME]]
            my [jsupermethod [self class] updateWhere] $wherekeysAndValues $updatedValues
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] [my jget METHOD_UPDATE] $e
            }
        }
    }
    

    method createTableStatement {} {
        set workFlowData [::WorkFlowData::getInstance]
        set stringBuffer [::StringMaker new]
        [[[[[[[[[[[[[[[[[$stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]] append [my jget tableName]] append [[my jget sqlStrings] jget START]] append [$workFlowData jget NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [[::StoreFrontData::getInstance] jget NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::DynamicObjectData::staticGet_NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [$workFlowData jget DATA]] append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]] append [[::EntryData::getInstance] jget TIMECREATED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[::EntryData::getInstance] jget LASTMODIFIED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[my jget sqlStrings] jget PRIMARY_KEY]] append [$workFlowData jget NAME]] append [[my jget sqlStrings] jget END]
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
jregisterclass {org.allbinary.data.tables.workflow.WorkFlowEntity} ::WorkFlowEntity {::WorkFlowEntityInterface}

namespace eval ::WorkFlowEntity {
}


