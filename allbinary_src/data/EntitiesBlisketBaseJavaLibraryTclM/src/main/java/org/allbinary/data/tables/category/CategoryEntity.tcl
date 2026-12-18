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
# package org.allbinary.data.tables.category
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::CategoryEntity]} {
    oo::define ::CategoryEntity superclass ::AbSqlBean
} else {
oo::class create ::CategoryEntity {
    superclass ::AbSqlBean
}
}

oo::define ::CategoryEntity {
    method initDefaults_CategoryEntity {} {
        my variable logUtil tableName
        set logUtil {}
        set tableName {}
    }
    method initFields_CategoryEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "categories"
        return
    }
    
    constructor {args} {
        my initDefaults_CategoryEntity
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs categoryFactoryInterface
                lappend jctorCalls [list jctor_CategoryEntity_1 {*}$jctorArgs]
                next [::InventoryDbInitInfo new]
                my initFields_CategoryEntity
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_CategoryEntity_2 {*}$jctorArgs]
                next [::InventoryDbInitInfo new]
                my initFields_CategoryEntity
                break
            }
            ::error "No matching CategoryEntity constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_CategoryEntity_1 {categoryFactoryInterface} {
        
        my setTableName [my jget tableName]
    }
    
    method jctor_CategoryEntity_2 {} {
        
        my setTableName [my jget tableName]
    }
    
    method insert {args} {
        if {[llength $args] == 1 && [joverload $args {Category}]} {
            lassign $args category
        my variable logUtil
        try {
            set categoryVector [$category toVector]
            set values [::BasicArrayListD new]
            $values add [$categoryVector get 0]
            $values add [$categoryVector get 1]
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
            return
        }
        if {[llength $args] == 1 && [joverload $args {BasicArrayList}]} {
            lassign $args values
        my [jsupermethod [self class] insert] $values
            return
        }
        return [next {*}$args]
    }
    
    method delete {args} {
        if {[llength $args] == 1} {
            lassign $args value
        my variable logUtil
        try {
            my [jsupermethod [self class] deleteWhere] [[::CategoryData::getInstance] jget NAME] $value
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
    

    method createTableStatement {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]
        $stringBuffer append [my jget tableName]
        $stringBuffer append [[my jget sqlStrings] jget START]
        $stringBuffer append [[::CategoryData::getInstance] jget NAME]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]
        $stringBuffer append [[::CategoryData::getInstance] jget LEVEL]
        $stringBuffer append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]
        $stringBuffer append [[my jget sqlStrings] jget PRIMARY_KEY]
        $stringBuffer append [[::CategoryData::getInstance] jget NAME]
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
        my [jsupermethod [self class] updateWhere] [[::CategoryData::getInstance] jget NAME] [$updatedValues get [[::CategoryData::getInstance] jget NAME]] $updatedValues
    }
    

    method dropTable {} {
        return [my [jsupermethod [self class] dropTable]]
    }
    
}
jregisterclass {org.allbinary.data.tables.category.CategoryEntity} ::CategoryEntity {::CategoryEntityInterface}

namespace eval ::CategoryEntity {
}


