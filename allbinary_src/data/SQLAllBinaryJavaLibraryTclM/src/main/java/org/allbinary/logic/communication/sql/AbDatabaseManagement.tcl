# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::AbDatabaseManagement]} {
    oo::define ::AbDatabaseManagement superclass ::AbSqlBean
} else {
oo::class create ::AbDatabaseManagement {
    superclass ::AbSqlBean
}
}

oo::define ::AbDatabaseManagement {
    method initDefaults_AbDatabaseManagement {} {
        my variable logUtil commonStrings sqlCommandLog GRANT_ALL DOT_STAR TO AT_LOCALHOST IDENTIFIED_BY WITH_GRANT_OPTION FAILED GET_HOST_NAME METHOD_ADD_USER METHOD_ADD_USERS METHOD_ADD_DB METHOD_ADD_DATABASES METHOD_ADD_TABLES UNABLE_TO_CREATE_USER UNABLE_TO_CREATE_DATABASE UNABLE_TO_CREATE_TABLES ADD_TABLES_RESULTS_LABEL
        set logUtil {}
        set commonStrings {}
        set sqlCommandLog {}
        set GRANT_ALL {}
        set DOT_STAR {}
        set TO {}
        set AT_LOCALHOST {}
        set IDENTIFIED_BY {}
        set WITH_GRANT_OPTION {}
        set FAILED {}
        set GET_HOST_NAME {}
        set METHOD_ADD_USER {}
        set METHOD_ADD_USERS {}
        set METHOD_ADD_DB {}
        set METHOD_ADD_DATABASES {}
        set METHOD_ADD_TABLES {}
        set UNABLE_TO_CREATE_USER {}
        set UNABLE_TO_CREATE_DATABASE {}
        set UNABLE_TO_CREATE_TABLES {}
        set ADD_TABLES_RESULTS_LABEL {}
    }
    method initFields_AbDatabaseManagement {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset sqlCommandLog [::StringMaker new]
        my jset GRANT_ALL "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON "
        my jset DOT_STAR ".*"
        my jset TO " TO "
        my jset AT_LOCALHOST "@localhost"
        my jset IDENTIFIED_BY " IDENTIFIED BY '"
        my jset WITH_GRANT_OPTION "' WITH GRANT OPTION"
        my jset FAILED "Failed"
        my jset GET_HOST_NAME "getHostName()"
        my jset METHOD_ADD_USER "addUser()"
        my jset METHOD_ADD_USERS "addUsers()"
        my jset METHOD_ADD_DB "addDb()"
        my jset METHOD_ADD_DATABASES "addDatabases()"
        my jset METHOD_ADD_TABLES "addTables()"
        my jset UNABLE_TO_CREATE_USER "Unable to Create User: "
        my jset UNABLE_TO_CREATE_DATABASE "Unable to Create Database: "
        my jset UNABLE_TO_CREATE_TABLES "Unable to Create Tables"
        my jset ADD_TABLES_RESULTS_LABEL "Add Table Results: "
        return
    }
    
    constructor {args} {
        my initDefaults_AbDatabaseManagement
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {DatabaseConnectionInfoInterface}]} {
                lassign $jctorArgs databaseConnectionInfoInterface
                lappend jctorCalls [list jctor_AbDatabaseManagement_1 {*}$jctorArgs]
                next $databaseConnectionInfoInterface
                my initFields_AbDatabaseManagement
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {DbConnectionInfo}]} {
                lassign $jctorArgs connectionInfo
                lappend jctorCalls [list jctor_AbDatabaseManagement_2 {*}$jctorArgs]
                next $connectionInfo
                my initFields_AbDatabaseManagement
                break
            }
            ::error "No matching AbDatabaseManagement constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_AbDatabaseManagement_1 {databaseConnectionInfoInterface} {
        
    }
    
    method jctor_AbDatabaseManagement_2 {connectionInfo} {
        
    }
    

    method getHostName {} {
        try {
            set addr [::InetAddress::getLocalHost]
            return [$addr getHostName]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [my jget FAILED] [self] [my jget GET_HOST_NAME] $e
            return {}
        }
    }
    
    method addDbUser {args} {
        if {[llength $args] == 4} {
            lassign $args hostName db userName password
        my variable sqlCommandLog
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my jget GRANT_ALL]
        $stringBuffer append $db
        $stringBuffer append [my jget DOT_STAR]
        $stringBuffer append [my jget TO]
        $stringBuffer append $userName
        $stringBuffer append $hostName
        $stringBuffer append [my jget IDENTIFIED_BY]
        $stringBuffer append $password
        $stringBuffer append [my jget WITH_GRANT_OPTION]
        set sqlStatement [jstr $stringBuffer]
        $sqlCommandLog append $sqlStatement
        $sqlCommandLog append [[my jget commonSeps] jget NEW_LINE]
        my [jsupermethod [self class] executeSQLStatement] $sqlStatement
        return true
            return
        }
        if {[llength $args] == 3} {
            lassign $args db userName password
        try {
            my addDbUser [my jget AT_LOCALHOST] $db $userName $password
            set hostName [my getHostName]
            if {[expr {$hostName ne {}}]} {
                my addDbUser $hostName $db $userName $password
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [string cat [my jget UNABLE_TO_CREATE_USER] $userName] [self] [my jget METHOD_ADD_USER] $e
            return false
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method addDb {db} {
        my variable sqlCommandLog
        try {
            set sqlStatement [string cat [[my jget sqlStrings] jget CREATE_DATABASE] $db]
            $sqlCommandLog append $sqlStatement
            $sqlCommandLog append [[my jget commonSeps] jget NEW_LINE]
            my [jsupermethod [self class] executeSQLStatement] $sqlStatement
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [string cat [my jget UNABLE_TO_CREATE_DATABASE] $db] [self] [my jget METHOD_ADD_DB] $e
            return false
        }
    }
}
jregisterclass {org.allbinary.logic.communication.sql.AbDatabaseManagement} ::AbDatabaseManagement

namespace eval ::AbDatabaseManagement {
}


