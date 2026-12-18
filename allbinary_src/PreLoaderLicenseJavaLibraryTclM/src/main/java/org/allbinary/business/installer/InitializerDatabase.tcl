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
# package org.allbinary.business.installer

if {[info object isa class ::InitializerDatabase]} {
    oo::define ::InitializerDatabase superclass ::JObject
} else {
oo::class create ::InitializerDatabase {
    superclass ::JObject
}
}

oo::define ::InitializerDatabase {
    method initDefaults_InitializerDatabase {} {
        my variable logUtil adminDbUserName adminDbPassword adminJdbcDriver adminSchema adminServer adminPort initDb
        set logUtil {}
        set adminDbUserName {}
        set adminDbPassword {}
        set adminJdbcDriver {}
        set adminSchema {}
        set adminServer {}
        set adminPort {}
        set initDb {}
    }
    method initFields_InitializerDatabase {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_InitializerDatabase
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {AbeClientInformationInterface Map}]} {
                lassign $jctorArgs abeClientInformation map
                lappend jctorCalls [list jctor_InitializerDatabase_1 {*}$jctorArgs]
                next 
                my initFields_InitializerDatabase
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {AbeClientInformationInterface HashMap}]} {
                lassign $jctorArgs abeClientInformation initHashMap
                lappend jctorCalls [list jctor_InitializerDatabase_2 {*}$jctorArgs]
                next 
                my initFields_InitializerDatabase
                break
            }
            ::error "No matching InitializerDatabase constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_InitializerDatabase_1 {abeClientInformation map} {
        set stringBuffer [::StringMaker new]
        set hashMap [[::StdUtil::getInstance] createHashMap]
        set keys [$map keySet]
        set keyArray [$keys toArray]
        set size [$keyArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set key [$keyArray get $index]
            set values [$map get $key]
            $hashMap put [jstringfrom $key] [jstringfrom [$values get 0]]
            $stringBuffer delete 0 [$stringBuffer length]
            $stringBuffer append "key: "
            $stringBuffer append $key
            $stringBuffer append " Value: "
            $stringBuffer append [$values get 0]
            [my jget logUtil] putF [jstr $stringBuffer] [self] "getFormData()"
        }
        my getFormData $abeClientInformation $hashMap
    }
    
    method jctor_InitializerDatabase_2 {abeClientInformation initHashMap} {
        my getFormData $abeClientInformation $initHashMap
    }
    

    method getFormData {abeClientInformation hashMap} {
        try {
            set initializerData [::InitializerData::getInstance]
            my setAdminDbUserName [$hashMap get [$initializerData jget DBUSER]]
            my setAdminDbPassword [$hashMap get [$initializerData jget DBPASSWORD]]
            my setAdminJdbcDriver [$hashMap get [$initializerData jget ADMINJDBCDRIVER]]
            my setAdminSchema [$hashMap get [$initializerData jget ADMINSCHEMA]]
            my setAdminServer [$hashMap get [$initializerData jget ADMINSERVER]]
            my setAdminPort [$hashMap get [$initializerData jget ADMINPORT]]
            set dbConnectionInfo [::DbConnectionInfo new]
            set adminDbName [[::StringUtil::getInstance] jget EMPTY_STRING]
            $dbConnectionInfo setJdbcDriver [my getAdminJdbcDriver]
            $dbConnectionInfo setName $adminDbName
            $dbConnectionInfo setUserName [my getAdminDbUserName]
            $dbConnectionInfo setPassword [my getAdminDbPassword]
            $dbConnectionInfo setSchema [my getAdminSchema]
            $dbConnectionInfo setServer [my getAdminServer]
            $dbConnectionInfo setPort [my getAdminPort]
            my jset initDb [::DynamicInitDb new $abeClientInformation $dbConnectionInfo]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put "Unable to get form data" [self] "getFormData()" $e
        }
    }
    

    method isJdbcDriverValid {jdbcDriverClassPathString} {
        try {
            [::Class::forName $jdbcDriverClassPathString] newInstance
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget IS_VALID] $e
            }
            return false
        }
    }
    

    method isValid {} {
        set isValid true
        if {[expr {![my isJdbcDriverValid [my jget adminJdbcDriver]]}]} {
            set isValid false
        }
        set stringValidationUtil [::StringValidationUtil::getInstance]
        if {[expr {![$stringValidationUtil isValidRequired [my jget adminDbUserName] [::InitializerDatabase::staticGet_MIN] [::InitializerDatabase::staticGet_MAX]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget adminDbPassword] [::InitializerDatabase::staticGet_MINPASSWORD] [::InitializerDatabase::staticGet_MAX]]}]} {
            set isValid false
        }
        return $isValid
    }
    

    method getJdbcDriverValidationInfo {jdbcDriver} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "The JDBC driver ("
        $stringBuffer append $jdbcDriver
        $stringBuffer append ") you have provided is not valid.<br/>"
        return [jstr $stringBuffer]
    }
    

    method getInvalidInfo {} {
        set isValid true
        set isJdbcDriversValid true
        set stringBuffer [::StringMaker new]
        if {[expr {![my isJdbcDriverValid [my jget adminJdbcDriver]]}]} {
            set isJdbcDriversValid false
            $stringBuffer append [my getJdbcDriverValidationInfo [my getAdminJdbcDriver]]
        }
        set stringValidationUtil [::StringValidationUtil::getInstance]
        if {[expr {![$stringValidationUtil isValidRequired [my jget adminDbUserName] [::InitializerDatabase::staticGet_MIN] [::InitializerDatabase::staticGet_MAX]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "Admin username should be < " [jstr [::InitializerDatabase::staticGet_MAX]]] " and > "] [jstr [::InitializerDatabase::staticGet_MIN]]] " characters in length.<br />"]
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget adminDbPassword] [::InitializerDatabase::staticGet_MINPASSWORD] [::InitializerDatabase::staticGet_MAX]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "Admin password should be < " [jstr [::InitializerDatabase::staticGet_MAX]]] " and > "] [jstr [::InitializerDatabase::staticGet_MINPASSWORD]]] " characters in length.<br />"]
        }
        if {[expr {!$isJdbcDriversValid}]} {
            $stringBuffer append [[::InitializerData::getInstance] getJdbcDriverSolutionInfo]
        }
        return [jstr $stringBuffer]
    }
    

    method createUsers {} {
        try {
            [my jget initDb] addUsers
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put "Unable to Create Users" [self] "createUsers()" $e
            return false
        }
    }
    

    method createDatabases {} {
        try {
            [my jget initDb] addDatabases
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put "Unable to Create Databases" [self] "createDatabases()" $e
            return false
        }
    }
    

    method createTables {} {
        try {
            [my jget initDb] addTables
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put "Unable to Create Tables" [self] "createTables()" $e
            return false
        }
    }
    

    method getAdminDbUserName {} {
        return [my jget adminDbUserName]
    }
    

    method setAdminDbUserName {adminDbUserName} {
        my jset adminDbUserName $adminDbUserName
    }
    

    method getAdminDbPassword {} {
        return [my jget adminDbPassword]
    }
    

    method setAdminDbPassword {adminDbPassword} {
        my jset adminDbPassword $adminDbPassword
    }
    

    method getAdminJdbcDriver {} {
        return [my jget adminJdbcDriver]
    }
    

    method setAdminJdbcDriver {adminJdbcDriver} {
        my jset adminJdbcDriver $adminJdbcDriver
    }
    

    method getAdminSchema {} {
        return [my jget adminSchema]
    }
    

    method setAdminSchema {adminSchema} {
        my jset adminSchema $adminSchema
    }
    

    method getAdminServer {} {
        return [my jget adminServer]
    }
    

    method setAdminServer {adminServer} {
        my jset adminServer $adminServer
    }
    

    method getAdminPort {} {
        return [my jget adminPort]
    }
    

    method setAdminPort {adminPort} {
        my jset adminPort $adminPort
    }
}
jregisterclass {org.allbinary.business.installer.InitializerDatabase} ::InitializerDatabase

namespace eval ::InitializerDatabase {
    variable MAXDBValue {}
    variable MAXDBSet 0
    proc staticGet_MAXDB {} {
        variable MAXDBValue
        variable MAXDBSet
        if {!$MAXDBSet} {
            set MAXDBSet 1
            set MAXDBValue 30
        }
        return $MAXDBValue
    }
    proc staticSet_MAXDB {value} {
        variable MAXDBValue
        variable MAXDBSet
        set MAXDBSet 1
        set MAXDBValue $value
    }
    variable MAXValue {}
    variable MAXSet 0
    proc staticGet_MAX {} {
        variable MAXValue
        variable MAXSet
        if {!$MAXSet} {
            set MAXSet 1
            set MAXValue 16
        }
        return $MAXValue
    }
    proc staticSet_MAX {value} {
        variable MAXValue
        variable MAXSet
        set MAXSet 1
        set MAXValue $value
    }
    variable MINValue {}
    variable MINSet 0
    proc staticGet_MIN {} {
        variable MINValue
        variable MINSet
        if {!$MINSet} {
            set MINSet 1
            set MINValue 4
        }
        return $MINValue
    }
    proc staticSet_MIN {value} {
        variable MINValue
        variable MINSet
        set MINSet 1
        set MINValue $value
    }
    variable MINPASSWORDValue {}
    variable MINPASSWORDSet 0
    proc staticGet_MINPASSWORD {} {
        variable MINPASSWORDValue
        variable MINPASSWORDSet
        if {!$MINPASSWORDSet} {
            set MINPASSWORDSet 1
            set MINPASSWORDValue 0
        }
        return $MINPASSWORDValue
    }
    proc staticSet_MINPASSWORD {value} {
        variable MINPASSWORDValue
        variable MINPASSWORDSet
        set MINPASSWORDSet 1
        set MINPASSWORDValue $value
    }
}


