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

if {[info object isa class ::AbSqlTableUtil]} {
    oo::define ::AbSqlTableUtil superclass ::JObject
} else {
oo::class create ::AbSqlTableUtil {
    superclass ::JObject
}
}

oo::define ::AbSqlTableUtil {
    method initDefaults_AbSqlTableUtil {} {
        my variable TABLE_LABEL stringUtil commonStrings commonSeps sqlStrings
        set TABLE_LABEL {}
        set stringUtil {}
        set commonStrings {}
        set commonSeps {}
        set sqlStrings {}
    }
    method initFields_AbSqlTableUtil {} {
        my jset TABLE_LABEL "Table: "
        my jset stringUtil [::StringUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        my jset sqlStrings [::SqlStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_AbSqlTableUtil
        next
        my initFields_AbSqlTableUtil
    }
    
    

    method backupTable {abSqlTable} {
        set tableName [$abSqlTable getTableName]
        return [string cat [string cat [my jget TABLE_LABEL] $tableName] " Backup Failed"]
    }
    

    method restoreTable {abSqlTable portion} {
        set tableName [$abSqlTable getTableName]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my jget TABLE_LABEL]
        $stringBuffer append $tableName
        $stringBuffer append " Restoration Failed"
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.logic.communication.sql.AbSqlTableUtil} ::AbSqlTableUtil

namespace eval ::AbSqlTableUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AbSqlTableUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::AbSqlTableUtil::staticGet_instance]
    }
}


