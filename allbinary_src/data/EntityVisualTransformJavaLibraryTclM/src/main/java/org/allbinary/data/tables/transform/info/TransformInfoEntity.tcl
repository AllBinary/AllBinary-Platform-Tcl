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
# package org.allbinary.data.tables.transform.info
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::TransformInfoEntity]} {
    oo::define ::TransformInfoEntity superclass ::AbSqlBean
} else {
oo::class create ::TransformInfoEntity {
    superclass ::AbSqlBean
}
}

oo::define ::TransformInfoEntity {
    method initDefaults_TransformInfoEntity {} {
        my variable logUtil tableName abeClientInformation transformInfoFactoryInterface transformInfoObjectConfigAndManipulatorFactoryInterface transformInfoObjectConfigGeneratorFactoryInterface
        set logUtil {}
        set tableName {}
        set abeClientInformation {}
        set transformInfoFactoryInterface {}
        set transformInfoObjectConfigAndManipulatorFactoryInterface {}
        set transformInfoObjectConfigGeneratorFactoryInterface {}
    }
    method initFields_TransformInfoEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "transforminfo"
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        
        
        
        return
    }
    
    constructor {transformInfoObjectConfigGeneratorFactoryInterface transformInfoObjectConfigAndManipulatorFactoryInterface transformInfoFactoryInterface} {
        my initDefaults_TransformInfoEntity
        next [::UserDbInitInfo new]
        my initFields_TransformInfoEntity
        my setTableName [my jget tableName]
        my jset transformInfoObjectConfigGeneratorFactoryInterface $transformInfoObjectConfigGeneratorFactoryInterface
        my jset transformInfoObjectConfigAndManipulatorFactoryInterface $transformInfoObjectConfigAndManipulatorFactoryInterface
        my jset transformInfoFactoryInterface $transformInfoFactoryInterface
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
            my [jsupermethod [self class] deleteWhere] [[::TransformInfoData::getInstance] jget NAME] $value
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
    
    method get {args} {
        if {[llength $args] == 3} {
            lassign $args name propertiesHashMap pageContext
        set transformInfoData [::TransformInfoData::getInstance]
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        $keysAndValues put [$transformInfoData jget NAME] $name
        set hashMap [my [jsupermethod [self class] getRow] $keysAndValues]
        if {[expr {$hashMap ne {}}]} {
            set anyType [$hashMap get [$transformInfoData jget OBJECTCONFIG]]
            if {[expr {$anyType ne {}}]} {
                set string $anyType
                $hashMap put [$transformInfoData jget OBJECTCONFIG] [jstringfrom [::Encoder::decode $string]]
            }
            set objectData [$hashMap get [$transformInfoData jget DATA]]
            if {[expr {$objectData ne {}}]} {
                set string $objectData
                $hashMap put [$transformInfoData jget DATA] [jstringfrom [::Encoder::decode $string]]
            }
            return [[my jget transformInfoFactoryInterface] getInstance $hashMap $propertiesHashMap $pageContext]
        } else {
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    

    method getObjectConfigs {storeName} {
        set objectConfigVector [::BasicArrayListD new]
        set objectConfigColumnVector [my getColumnWhere [[::TransformInfoData::getInstance] jget OBJECTCONFIG] [[::StoreFrontData::getInstance] jget NAME] $storeName]
        set size [$objectConfigColumnVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set objectConfigString [$objectConfigColumnVector get $i]
            set objectConfigString [jstringfrom [::Encoder::decode $objectConfigString]]
            $objectConfigVector add [[my jget transformInfoObjectConfigAndManipulatorFactoryInterface] getInstance [my jget abeClientInformation] [self] [::DomDocumentHelper::create $objectConfigString]]
        }
        return $objectConfigVector
    }
    

    method getNames {storeName} {
        set viewNameVector [::BasicArrayListD new]
        set columnVector [my getColumnWhere [[::TransformInfoData::getInstance] jget NAME] [[::StoreFrontData::getInstance] jget NAME] $storeName]
        set size [$columnVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set viewNameString [$columnVector get $i]
            $viewNameVector add $viewNameString
        }
        return $viewNameVector
    }
    

    method createTableStatement {} {
        set transformInfoData [::TransformInfoData::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]
        $stringBuffer append [my jget tableName]
        $stringBuffer append [[my jget sqlStrings] jget START]
        $stringBuffer append [$transformInfoData jget NAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [[::StoreFrontData::getInstance] jget NAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$transformInfoData jget OBJECTFILENAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$transformInfoData jget OBJECT]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [$transformInfoData jget OBJECTCONFIGFILENAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$transformInfoData jget OBJECTCONFIG]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [$transformInfoData jget TEMPLATEFILENAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$transformInfoData jget TEMPLATE]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [$transformInfoData jget DATAFILENAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [$transformInfoData jget DATA]
        $stringBuffer append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]
        $stringBuffer append [[::EntryData::getInstance] jget LASTMODIFIED]
        $stringBuffer append [[::EntryData::getInstance] jget TIMECREATED]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [[my jget sqlStrings] jget PRIMARY_KEY]
        $stringBuffer append [$transformInfoData jget NAME]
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
    

    method update {updatedValues} {
        my [jsupermethod [self class] updateWhere] [[::TransformInfoData::getInstance] jget NAME] [$updatedValues get [[::TransformInfoData::getInstance] jget NAME]] $updatedValues
    }
    

    method dropTable {} {
        return [my [jsupermethod [self class] dropTable]]
    }
}
jregisterclass {org.allbinary.data.tables.transform.info.TransformInfoEntity} ::TransformInfoEntity {::TransformInfoEntityInterface}

namespace eval ::TransformInfoEntity {
}


