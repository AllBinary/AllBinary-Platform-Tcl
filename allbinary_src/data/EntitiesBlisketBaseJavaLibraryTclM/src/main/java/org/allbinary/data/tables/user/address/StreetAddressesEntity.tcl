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
# package org.allbinary.data.tables.user.address
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::StreetAddressesEntity]} {
    oo::define ::StreetAddressesEntity superclass ::AbSqlBean
} else {
oo::class create ::StreetAddressesEntity {
    superclass ::AbSqlBean
}
}

oo::define ::StreetAddressesEntity {
    method initDefaults_StreetAddressesEntity {} {
        my variable logUtil userName
        set logUtil {}
        set userName {}
    }
    method initFields_StreetAddressesEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_StreetAddressesEntity
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_StreetAddressesEntity_1 {*}$jctorArgs]
                next [::UserDbInitInfo new]
                my initFields_StreetAddressesEntity
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs userName
                lappend jctorCalls [list jctor_StreetAddressesEntity_2 {*}$jctorArgs]
                next [::UserDbInitInfo new]
                my initFields_StreetAddressesEntity
                break
            }
            ::error "No matching StreetAddressesEntity constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_StreetAddressesEntity_1 {} {
        
    }
    
    method jctor_StreetAddressesEntity_2 {userName} {
        
        my jset userName $userName
    }
    

    method remove {index} {
        my variable logUtil
        try {
            set whereHashMap [[::StdUtil::getInstance] createHashMap]
            $whereHashMap put [::UserData::staticGet_USERNAME] [my jget userName]
            $whereHashMap put [::StreetAddressData::staticGet_ID] [jstr $index]
            my [jsupermethod [self class] deleteWhere] $whereHashMap
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "remove"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "remove" $e
            }
        }
    }
    
    method add {args} {
        if {[llength $args] == 1} {
            lassign $args address
        my add $address [[::TableDataFactory::getInstance] jget INTEGER_MAX_VALUE_STRING]
            return
        }
        if {[llength $args] == 2} {
            lassign $args address index
        my variable logUtil
        try {
            set values [::BasicArrayListD new]
            $values add $index
            $values add [my jget userName]
            $values add [[::StringUtil::getInstance] jget EMPTY_STRING]
            $values add [$address getName]
            $values add [$address getStreet]
            $values add [$address getCity]
            $values add [$address getState]
            $values add [$address getCode]
            $values add [$address getCountry]
            set calendar [::Calendar::getInstance]
            set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
            $values add $time
            my [jsupermethod [self class] insert] $values
            my setDefault [my getLastId]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "add"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "add" $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method update {address} {
        my variable logUtil
        try {
            set addressHashMap [$address toHashMap]
            set whereKeyValuePairs [[::StdUtil::getInstance] createHashMap]
            $whereKeyValuePairs put [::StreetAddressData::staticGet_ID] [$address getId]
            $whereKeyValuePairs put [::UserData::staticGet_USERNAME] [my jget userName]
            my [jsupermethod [self class] updateWhere] $whereKeyValuePairs $addressHashMap
            my setDefault [$address getId]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "update"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "add" $e
            }
        }
    }
    

    method getLastId {} {
        return [my [jsupermethod [self class] getLargestIntegerInColumnWhere] [::StreetAddressData::staticGet_ID] [::UserData::staticGet_USERNAME] [my jget userName]]
    }
    
    method get {args} {
        if {[llength $args] == 0} {
        try {
            set streetAddressVector [::BasicArrayListD new]
            set keyAndValue [[::StdUtil::getInstance] createHashMap]
            $keyAndValue put [::UserData::staticGet_USERNAME] [my jget userName]
            set addressList [my [jsupermethod [self class] getRows] $keyAndValue]
            set size [$addressList size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set addressHashMap [$addressList get $index]
                set streetAddress [::StreetAddress new $addressHashMap]
                if {[expr {$streetAddress ne {}}]} {
                    $streetAddressVector add $streetAddress
                }
            }
            return $streetAddressVector
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] [[my jget commonStrings] jget GET] $e
            }
            return {}
        }
            return
        }
        if {[llength $args] == 1} {
            lassign $args index
        try {
            set keyAndValue [[::StdUtil::getInstance] createHashMap]
            $keyAndValue put [::UserData::staticGet_USERNAME] [my jget userName]
            $keyAndValue put [::StreetAddressData::staticGet_ID] [jstr $index]
            set addressHashMap [my [jsupermethod [self class] getRow] $keyAndValue]
            if {[expr {$addressHashMap ne {}}]} {
                return [::StreetAddress new $addressHashMap]
            } else {
                return {}
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] [[my jget commonStrings] jget GET] $e
            }
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method getDefault {} {
        my variable logUtil
        try {
            set addressHashMap [[::StdUtil::getInstance] createHashMap]
            set updateKeyAndValue [[::StdUtil::getInstance] createHashMap]
            $updateKeyAndValue put [::StreetAddressData::staticGet_DEFAULT] [::StreetAddressData::staticGet_DEFAULT]
            $updateKeyAndValue put [::UserData::staticGet_USERNAME] [my jget userName]
            set addressHashMap [my [jsupermethod [self class] getRow] $updateKeyAndValue]
            if {[expr {$addressHashMap ne {}}]} {
                set streetAddress [::StreetAddress new $addressHashMap]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "getDefault"
                }
                return $streetAddress
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $logUtil putF "No Default Address Found" [self] "getDefault"
                }
                return {}
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "getDefault" $e
            }
            return {}
        }
    }
    

    method setDefault {value} {
        my variable logUtil
        try {
            set updateKeyAndValue [[::StdUtil::getInstance] createHashMap]
            set whereKeyAndValue [[::StdUtil::getInstance] createHashMap]
            $whereKeyAndValue put [::UserData::staticGet_USERNAME] [my jget userName]
            set streetAddress [my getDefault]
            if {[expr {$streetAddress ne {}}]} {
                $updateKeyAndValue put [::StreetAddressData::staticGet_DEFAULT] [[::StringUtil::getInstance] jget EMPTY_STRING]
                $whereKeyAndValue put [::StreetAddressData::staticGet_ID] [$streetAddress getId]
                my [jsupermethod [self class] updateWhere] $whereKeyAndValue $updateKeyAndValue
            }
            $whereKeyAndValue put [::StreetAddressData::staticGet_ID] $value
            $updateKeyAndValue put [::StreetAddressData::staticGet_DEFAULT] [::StreetAddressData::staticGet_DEFAULT]
            my [jsupermethod [self class] updateWhere] $whereKeyAndValue $updateKeyAndValue
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "setDefault"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "setShippingAddress" $e
            }
        }
    }
    

    method getUserName {} {
        return [my jget userName]
    }
    

    method createTableStatement {} {
        set stringBuffer [::StringMaker new]
        [[[[[[[[[[[[[[[[[[[[[[[[[$stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]] append [my getTableName]] append [[my jget sqlStrings] jget START]] append [::StreetAddressData::staticGet_ID]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL]] append [::UserData::staticGet_USERNAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::StreetAddressData::staticGet_DEFAULT]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::StreetAddressData::staticGet_NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::StreetAddressData::staticGet_STREET]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::StreetAddressData::staticGet_CITY]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::StreetAddressData::staticGet_STATE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::StreetAddressData::staticGet_CODE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::StreetAddressData::staticGet_COUNTRY]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [[::EntryData::getInstance] jget TIMECREATED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[my jget sqlStrings] jget PRIMARY_KEY]] append [::StreetAddressData::staticGet_ID]] append [[my jget sqlStrings] jget END]
        return [jstr $stringBuffer]
    }
    
    method createTable {args} {
        if {[llength $args] == 0} {
        return [my [jsupermethod [self class] createTable] [my createTableStatement]]
            return
        }
        return [next {*}$args]
    }
    

    method drop {} {
        return [my [jsupermethod [self class] dropTable]]
    }
    

    method dropTable {} {
        return [my [jsupermethod [self class] dropTable]]
    }
}
jregisterclass {org.allbinary.data.tables.user.address.StreetAddressesEntity} ::StreetAddressesEntity {::StreetAddressesEntityInterface}

namespace eval ::StreetAddressesEntity {
}


