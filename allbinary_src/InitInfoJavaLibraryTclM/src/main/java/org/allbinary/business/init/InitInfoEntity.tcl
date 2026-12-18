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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InitSql}

if {[info object isa class ::InitInfoEntity]} {
    oo::define ::InitInfoEntity superclass ::InitSql
} else {
oo::class create ::InitInfoEntity {
    superclass ::InitSql
}
}

oo::define ::InitInfoEntity {
    method initDefaults_InitInfoEntity {} {
        my variable NAME NOTHING tableName tableData NOT_IN_DB METHOD_GET METHOD_IS METHOD_ADD CREATED_SUCCESS FAILED_TO_CREATE
        set NAME {}
        set NOTHING {}
        set tableName {}
        set tableData {}
        set NOT_IN_DB {}
        set METHOD_GET {}
        set METHOD_IS {}
        set METHOD_ADD {}
        set CREATED_SUCCESS {}
        set FAILED_TO_CREATE {}
    }
    method initFields_InitInfoEntity {} {
        my jset NAME "InitInfoEntity"
        my jset NOTHING "NOTHING"
        my jset tableName "initdata"
        
        my jset NOT_IN_DB "Not In DB"
        my jset METHOD_GET "get()"
        my jset METHOD_IS "is()"
        my jset METHOD_ADD "add()"
        my jset CREATED_SUCCESS " Created Successfully"
        my jset FAILED_TO_CREATE "Failed to create "
        return
    }
    
    constructor {} {
        my initDefaults_InitInfoEntity
        next [::UserDbInitInfo new]
        my initFields_InitInfoEntity
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]
        $stringBuffer append [my jget tableName]
        $stringBuffer append [[my jget sqlStrings] jget START]
        $stringBuffer append [my jget NOTHING]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [[::InitInfo::getInstance] jget TESTING]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [[::InitInfo::getInstance] jget TESTHTMLPATH]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [[::InitInfo::getInstance] jget MAINPATH]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [[my jget sqlStrings] jget PRIMARY_KEY]
        $stringBuffer append [my jget NOTHING]
        $stringBuffer append [[my jget sqlStrings] jget END]
        my jset tableData [jstr $stringBuffer]
        my setTable [my jget tableName]
    }
    
    method get {args} {
        if {[llength $args] == 0} {
        my variable NAME NOTHING METHOD_GET
        try {
            set keyAndValue [[::StdUtil::getInstance] createHashMap]
            $keyAndValue put $NOTHING $NOTHING
            set hashMap [my getRow $keyAndValue]
            if {[expr {$hashMap ne {}}]} {
                [::InitInfo::getInstance] set $hashMap
                return true
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADER]]} {
                    ::PreLogUtil::put [my jget NOT_IN_DB] $NAME $METHOD_GET
                }
                return false
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] $NAME $METHOD_GET $e
            }
            return false
        }
            return
        }
        return [next {*}$args]
    }
    

    method is {} {
        my variable NAME NOTHING METHOD_IS
        try {
            set keyAndValue [[::StdUtil::getInstance] createHashMap]
            $keyAndValue put $NOTHING $NOTHING
            set hashMap [my getRow $keyAndValue]
            if {[expr {$hashMap ne {}}]} {
                return true
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADER]]} {
                    ::PreLogUtil::put [my jget NOT_IN_DB] $NAME $METHOD_IS
                }
                return false
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] $NAME $METHOD_IS $e
            }
            return false
        }
    }
    

    method update {} {
        my variable NOTHING
        my updateWhere $NOTHING $NOTHING [[::InitInfo::getInstance] toHashMap]
    }
    
    method add {args} {
        if {[llength $args] == 0} {
        try {
            set values [::BasicArrayListD new]
            $values add [my jget NOTHING]
            $values add [[::InitInfo::getInstance] getTesting]
            $values add [[::InitInfo::getInstance] getTestHtmlPath]
            $values add [[::InitInfo::getInstance] getMainPath]
            my insert $values
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] [my jget NAME] [my jget METHOD_ADD] $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    method createTable {args} {
        if {[llength $args] == 0} {
        my variable tableData
        if {[my [jsupermethod [self class] createTable] $tableData]} {
            return [string cat [my jget tableName] [my jget CREATED_SUCCESS]]
        } else {
            set stringBuffer [::StringMaker new]
            $stringBuffer append [my jget FAILED_TO_CREATE]
            $stringBuffer append $tableData
            $stringBuffer append [[::AbPathData::getInstance] jget EXTENSION_SEP]
            return [jstr $stringBuffer]
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.business.init.InitInfoEntity} ::InitInfoEntity

namespace eval ::InitInfoEntity {
}


