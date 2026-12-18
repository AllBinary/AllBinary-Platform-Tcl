# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.data.tables.generator
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::IdGeneratorEntity]} {
    oo::define ::IdGeneratorEntity superclass ::AbSqlBean
} else {
oo::class create ::IdGeneratorEntity {
    superclass ::AbSqlBean
}
}

oo::define ::IdGeneratorEntity {
    method initDefaults_IdGeneratorEntity {} {
        my variable logUtil tableName tableData NAME VALUE
        set logUtil {}
        set tableName {}
        set tableData {}
        set NAME {}
        set VALUE {}
    }
    method initFields_IdGeneratorEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "idgenerator"
        
        my jset NAME "NAME"
        my jset VALUE "VALUE"
        return
    }
    
    constructor {} {
        my initDefaults_IdGeneratorEntity
        next [::UserDbInitInfo new]
        my initFields_IdGeneratorEntity
        my jset tableData [jstr [[[[[[[[[[[::StringMaker new] append [[my jget sqlStrings] jget CREATE_TABLE]] append [my jget tableName]] append [[my jget sqlStrings] jget START]] append [my jget NAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [my jget VALUE]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[my jget sqlStrings] jget PRIMARY_KEY]] append [my jget NAME]] append [[my jget sqlStrings] jget END]]]
        my [jsupermethod [self class] setTableName] [my jget tableName]
    }
    
    method get {args} {
        if {[llength $args] == 1} {
            lassign $args name
        my variable NAME
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        $keysAndValues put $NAME $name
        set hashMap [my [jsupermethod [self class] getRow] $keysAndValues]
        if {[expr {[jcompareto [$hashMap get $NAME] $name] != 0}]} {
            ::error [jexception Exception "results do not match"]
        }
        set value [$hashMap get [my jget VALUE]]
        return [string trim $value]
            return
        }
        return [next {*}$args]
    }
    

    method insert {values} {
        my variable logUtil
        try {
            my [jsupermethod [self class] insert] $values
            $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] [my jget INSERT]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget FAILURE] [self] [my jget INSERT] $e
        }
    }
    
    method delete {args} {
        if {[llength $args] == 1} {
            lassign $args value
        my variable logUtil
        try {
            my [jsupermethod [self class] deleteWhere] [my jget NAME] $value
            $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] [[my jget commonStrings] jget delete]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget FAILURE] [self] [[my jget commonStrings] jget delete] $e
        }
            return
        }
        return [next {*}$args]
    }
    
    method update {args} {
        if {[llength $args] == 2} {
            lassign $args name value
        set map [[::StdUtil::getInstance] createHashMap]
        $map put [my jget NAME] $name
        $map put [my jget VALUE] [jstr $value]
        my update $map
            return
        }
        if {[llength $args] == 1} {
            lassign $args hashMap
        my variable NAME
        my [jsupermethod [self class] updateWhere] $NAME [$hashMap get $NAME] $hashMap
            return
        }
        return [next {*}$args]
    }
    
    
    method createTable {args} {
        if {[llength $args] == 0} {
        set returnStr [my [jsupermethod [self class] createTable] [my jget tableData]]
        return $returnStr
            return
        }
        return [next {*}$args]
    }
    

    method dropTable {} {
        return [my [jsupermethod [self class] dropTable]]
    }
    
    method deleteWhere {args} {
        if {[llength $args] == 2} {
            lassign $args key value
        my [jsupermethod [self class] deleteWhere] $key $value
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.data.tables.generator.IdGeneratorEntity} ::IdGeneratorEntity {::IdGeneratorEntityInterface}

namespace eval ::IdGeneratorEntity {
}


