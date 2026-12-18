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
# package org.allbinary.data.tables.staticpages
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::StaticPagesEntity]} {
    oo::define ::StaticPagesEntity superclass ::AbSqlBean
} else {
oo::class create ::StaticPagesEntity {
    superclass ::AbSqlBean
}
}

oo::define ::StaticPagesEntity {
    method initDefaults_StaticPagesEntity {} {
        my variable logUtil basicItemData TABLENAME
        set logUtil {}
        set basicItemData {}
        set TABLENAME {}
    }
    method initFields_StaticPagesEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        my jset TABLENAME "staticpages"
        return
    }
    
    constructor {} {
        my initDefaults_StaticPagesEntity
        next [::StaticPagesDbInitInfo new]
        my initFields_StaticPagesEntity
        my setTableName [my jget TABLENAME]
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
    
    method getFile {args} {
        if {[llength $args] == 2} {
            lassign $args store keywords
        set whereHashMap [[::StdUtil::getInstance] createHashMap]
        $whereHashMap put [[::StoreFrontData::getInstance] jget NAME] $store
        $whereHashMap put [[my jget basicItemData] jget KEYWORDS] $keywords
        set file [my [jsupermethod [self class] getField] $whereHashMap [::SearchData::staticGet_PAGE]]
        return $file
            return
        }
        return [next {*}$args]
    }
    
    method delete {args} {
        if {[llength $args] == 1} {
            lassign $args keywords
        my [jsupermethod [self class] deleteWhere] [[my jget basicItemData] jget KEYWORDS] $keywords
            return
        }
        return [next {*}$args]
    }
    

    method dropTable {} {
        set returnStr [my [jsupermethod [self class] dropTable]]
        return $returnStr
    }
    

    method update {updatedValues} {
        my variable basicItemData
        my [jsupermethod [self class] updateWhere] [$basicItemData jget KEYWORDS] [$updatedValues get [$basicItemData jget KEYWORDS]] $updatedValues
    }
    

    method createTableStatement {} {
        my variable basicItemData
        set stringBuffer [::StringMaker new]
        [[[[[[[[[[[[[$stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]] append [my jget TABLENAME]] append [[my jget sqlStrings] jget START]] append [[::StoreFrontData::getInstance] jget NAME]] append [[my jget sqlTypeStrings] jget SIXTY_CHAR_COLUMN_NOT_NULL]] append [$basicItemData jget KEYWORDS]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::SearchData::staticGet_PAGE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [[my jget sqlStrings] jget PRIMARY_KEY]] append [[::StoreFrontData::getInstance] jget NAME]] append [[::CommonSeps::getInstance] jget COMMA_SEP]] append [$basicItemData jget KEYWORDS]] append [[my jget sqlStrings] jget END]
        return [jstr $stringBuffer]
    }
    
    method createTable {args} {
        if {[llength $args] == 0} {
        return [my [jsupermethod [self class] createTable] [my createTableStatement]]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.data.tables.staticpages.StaticPagesEntity} ::StaticPagesEntity {::StaticPagesEntityInterface}

namespace eval ::StaticPagesEntity {
}


