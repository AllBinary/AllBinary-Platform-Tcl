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

#Warning you must have sql root access
if {[info object isa class ::InitDb]} {
    oo::define ::InitDb superclass ::JObject
} else {
oo::class create ::InitDb {
    superclass ::JObject
}
}

oo::define ::InitDb {
    method initDefaults_InitDb {} {
        my variable anyType METHOD_CALL_GET_HOST_NAME METHOD_CALL_ADD_USERS METHOD_CALL_ADD_DATABASES METHOD_CALL_ADD_TABLES METHOD_CALL_TEMP_MAIN_PATH METHOD_CALL_MAIN_PATH
        set anyType {}
        set METHOD_CALL_GET_HOST_NAME {}
        set METHOD_CALL_ADD_USERS {}
        set METHOD_CALL_ADD_DATABASES {}
        set METHOD_CALL_ADD_TABLES {}
        set METHOD_CALL_TEMP_MAIN_PATH {}
        set METHOD_CALL_MAIN_PATH {}
    }
    method initFields_InitDb {} {
        
        my jset METHOD_CALL_GET_HOST_NAME "getHostName"
        my jset METHOD_CALL_ADD_USERS "addUsers"
        my jset METHOD_CALL_ADD_DATABASES "addDatabases"
        my jset METHOD_CALL_ADD_TABLES "addTables"
        my jset METHOD_CALL_TEMP_MAIN_PATH "useTemporaryMainPath"
        my jset METHOD_CALL_MAIN_PATH "useNormalMainPath"
        return
    }
    
    constructor {args} {
        my initDefaults_InitDb
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_InitDb_1 {*}$jctorArgs]
                next 
                my initFields_InitDb
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs dbConnectionInfo
                lappend jctorCalls [list jctor_InitDb_2 {*}$jctorArgs]
                next 
                my initFields_InitDb
                break
            }
            ::error "No matching InitDb constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_InitDb_1 {} {
    }
    
    method jctor_InitDb_2 {dbConnectionInfo} {
    }
    

    method setHelper {anyType} {
        my jset anyType $anyType
    }
    

    method getHelper {} {
        return [my jget anyType]
    }
    

    method getHostName {} {
        my variable anyType
        try {
            set dynamicClass [jclassname $anyType]
            set method [$dynamicClass getMethod [my jget METHOD_CALL_GET_HOST_NAME] {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return {}
        }
    }
    

    method addUsers {} {
        my variable anyType
        try {
            set dynamicClass [jclassname $anyType]
            set method [$dynamicClass getMethod [my jget METHOD_CALL_ADD_USERS] {}]
            set result [$method invoke $anyType {}]
            return [junbox $result booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return false
        }
    }
    

    method addDatabases {} {
        my variable anyType
        try {
            set dynamicClass [jclassname $anyType]
            set method [$dynamicClass getMethod [my jget METHOD_CALL_ADD_DATABASES] {}]
            set result [$method invoke $anyType {}]
            return [junbox $result booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return false
        }
    }
    

    method addTables {} {
        my variable anyType
        try {
            set dynamicClass [jclassname $anyType]
            set method [$dynamicClass getMethod [my jget METHOD_CALL_ADD_TABLES] {}]
            set result [$method invoke $anyType {}]
            return [junbox $result booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return false
        }
    }
    

    method useTemporaryMainPath {} {
        my variable anyType
        try {
            set dynamicClass [jclassname $anyType]
            set method [$dynamicClass getMethod [my jget METHOD_CALL_TEMP_MAIN_PATH] {}]
            set result [$method invoke $anyType {}]
            return [junbox $result booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return false
        }
    }
    

    method useNormalMainPath {} {
        my variable anyType
        try {
            set dynamicClass [jclassname $anyType]
            set method [$dynamicClass getMethod [my jget METHOD_CALL_MAIN_PATH] {}]
            set result [$method invoke $anyType {}]
            return [junbox $result booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return false
        }
    }
}
jregisterclass {org.allbinary.business.installer.InitDb} ::InitDb

namespace eval ::InitDb {
}


