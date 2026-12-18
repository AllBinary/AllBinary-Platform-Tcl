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
# package org.allbinary.data.tables.user
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbSqlBean}

if {[info object isa class ::UserEntity]} {
    oo::define ::UserEntity superclass ::AbSqlBean
} else {
oo::class create ::UserEntity {
    superclass ::AbSqlBean
}
}

oo::define ::UserEntity {
    method initDefaults_UserEntity {} {
        my variable logUtil tableName COMMAND_SUCCESS_FOR_USER PASSWORD_LABEL EQUALS COMMAND_SUCCESS_BUT_LOGIN_FAILED INVALID_PASSWORD_LABEL NOT_EQUAL END_QUOTES
        set logUtil {}
        set tableName {}
        set COMMAND_SUCCESS_FOR_USER {}
        set PASSWORD_LABEL {}
        set EQUALS {}
        set COMMAND_SUCCESS_BUT_LOGIN_FAILED {}
        set INVALID_PASSWORD_LABEL {}
        set NOT_EQUAL {}
        set END_QUOTES {}
    }
    method initFields_UserEntity {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset tableName "user"
        my jset COMMAND_SUCCESS_FOR_USER "Command Success for user: "
        my jset PASSWORD_LABEL " Password: "
        my jset EQUALS "=="
        my jset COMMAND_SUCCESS_BUT_LOGIN_FAILED "Command Success but login failed for user: "
        my jset INVALID_PASSWORD_LABEL " Password: \n\""
        my jset NOT_EQUAL "\"!=\""
        my jset END_QUOTES [[::CommonSeps::getInstance] jget QUOTE]
        return
    }
    
    constructor {} {
        my initDefaults_UserEntity
        next [::UserDbInitInfo new]
        my initFields_UserEntity
        my setTableName [my jget tableName]
    }
    
    method insert {args} {
        if {[llength $args] == 1} {
            lassign $args values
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
            return
        }
        return [next {*}$args]
    }
    

    method getAdministrators {} {
        return [my getUsersWithRole [[::UserRoleFactory::getInstance] jget ADMINISTRATOR]]
    }
    

    method getStoreManagers {storeFrontInterface} {
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        set usersVector [::BasicArrayListD new]
        $keysAndValues put [jstr [::UserRoleData::staticGet_NAME]] [jstr [[::UserRoleFactory::getInstance] jget STOREMANAGER]]
        $keysAndValues put [::UserData::staticGet_PERMISSIONS] [$storeFrontInterface getName]
        set usersHashMapVector [my [jsupermethod [self class] getRows] $keysAndValues]
        set size [$usersHashMapVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set userHashMap [$usersHashMapVector get $i]
            if {[expr {$userHashMap ne {}}]} {
                $usersVector add [::User new $userHashMap]
            }
        }
        return $usersVector
    }
    

    method getCustomers {} {
        return [my getUsersWithRole [[::UserRoleFactory::getInstance] jget CUSTOMER]]
    }
    

    method getUsersWithRole {userRole} {
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        set usersVector [::BasicArrayListD new]
        $keysAndValues put [jstr [::UserRoleData::staticGet_NAME]] [jstr $userRole]
        set usersHashMapVector [my [jsupermethod [self class] getRows] $keysAndValues]
        set size [$usersHashMapVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set userHashMap [$usersHashMapVector get $index]
            if {[expr {$userHashMap ne {}}]} {
                $usersVector add [::User new $userHashMap]
            }
        }
        return $usersVector
    }
    

    method getUsers {storeFrontInterface} {
        set keysAndValues [[::StdUtil::getInstance] createHashMap]
        set usersVector [::BasicArrayListD new]
        $keysAndValues put [[::StoreFrontData::getInstance] jget NAME] [$storeFrontInterface getName]
        set usersHashMapVector [my [jsupermethod [self class] getRows] $keysAndValues]
        set size [$usersHashMapVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set userHashMap [$usersHashMapVector get $index]
            if {[expr {$userHashMap ne {}}]} {
                $usersVector add [::User new $userHashMap]
            }
        }
        return $usersVector
    }
    

    method getUser {userName} {
        set row [[::StdUtil::getInstance] createHashMap]
        $row put [::UserData::staticGet_USERNAME] $userName
        set userHashMap [my [jsupermethod [self class] getRow] $row]
        if {[expr {$userHashMap ne {}}]} {
            return [::CreateUserFactory::getInstance $userHashMap]
        } else {
            return {}
        }
    }
    
    method deleteWhere {args} {
        if {[llength $args] == 2} {
            lassign $args key value
        my variable logUtil
        try {
            my [jsupermethod [self class] deleteWhere] $key $value
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [[my jget commonStrings] jget SUCCESS] [self] "deleteWhere"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "deleteWhere" $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method login {userName password} {
        my variable logUtil
        try {
            set isUserNameAndPasswordCorrect 0
            set result [my [jsupermethod [self class] getField] [::UserData::staticGet_USERNAME] $userName [::UserData::staticGet_PASSWORD]]
            set encryption [my [jsupermethod [self class] getField] [::UserData::staticGet_USERNAME] $userName [[::EntryData::getInstance] jget ENCRYPTION]]
            if {[expr {[expr {$encryption ne {}}] && [expr {[jcompareto $encryption [[my jget stringUtil] jget EMPTY_STRING]] != 0}]}]} {
                set isUserNameAndPasswordCorrect [jcompareto $result [[::SuperCrypt new [junbox $encryption intValue]] encrypt $password]]
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $logUtil putF [string cat [string cat "Command Success but login failed for user: " $userName] " because user did not exist"] [self] "login"
                }
                return [::GLOBALS2::staticGet_LOGINFAILED]
            }
            if {[expr {$isUserNameAndPasswordCorrect == 0}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append [my jget COMMAND_SUCCESS_FOR_USER]
                    $stringBuffer append $userName
                    $stringBuffer append [my jget PASSWORD_LABEL]
                    $stringBuffer append $password
                    $stringBuffer append [my jget EQUALS]
                    $stringBuffer append $result
                    $logUtil putF [jstr $stringBuffer] [self] "login"
                }
                return [::GLOBALS2::staticGet_LOGINSUCCESS]
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append [my jget COMMAND_SUCCESS_BUT_LOGIN_FAILED]
                    $stringBuffer append $userName
                    $stringBuffer append [my jget INVALID_PASSWORD_LABEL]
                    $stringBuffer append [[::SuperCrypt new [junbox $encryption intValue]] encrypt $password]
                    $stringBuffer append [my jget NOT_EQUAL]
                    $stringBuffer append $result
                    $stringBuffer append [my jget END_QUOTES]
                    $logUtil putF [jstr $stringBuffer] [self] "login"
                }
                return [::GLOBALS2::staticGet_LOGINFAILED]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "login" $e
            }
            return "Error"
        }
    }
    

    method update {userName updatedValues} {
        my [jsupermethod [self class] updateWhere] [::UserData::staticGet_USERNAME] $userName $updatedValues
    }
    

    method dropTables {} {
        return [my [jsupermethod [self class] dropTable]]
    }
    

    method createTableStatement {} {
        set entryData [::EntryData::getInstance]
        set stringBuffer [::StringMaker new]
        [[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[$stringBuffer append [[my jget sqlStrings] jget CREATE_TABLE]] append [my jget tableName]] append [[my jget sqlStrings] jget START]] append [::UserData::staticGet_USERNAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::UserData::staticGet_PREFIXNAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::UserData::staticGet_FIRSTNAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::UserData::staticGet_LASTNAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::UserData::staticGet_MIDDLENAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::UserData::staticGet_SUFFIXNAME]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::UserData::staticGet_COMPANY]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::UserData::staticGet_POSITIONATCOMPANY]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::UserData::staticGet_MAINEMAIL]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::UserData::staticGet_SECONDARYEMAIL]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::UserData::staticGet_HOMEPHONE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::UserData::staticGet_CELLPHONE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::UserData::staticGet_WORKPHONE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::UserData::staticGet_OTHERCONTACT]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::UserData::staticGet_ELECTRONICDEVICE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::UserData::staticGet_FAX]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [jstr [::UserRoleData::staticGet_NAME]]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [::UserData::staticGet_CONFIGURATION]] append [[my jget sqlTypeStrings] jget BLOB_NOT_NULL]] append [::UserData::staticGet_PERMISSIONS]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [$entryData jget ENCRYPTION]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [::UserData::staticGet_SECRET]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [::UserData::staticGet_PASSWORD]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN_NOT_NULL]] append [$entryData jget ENABLE]] append [[my jget sqlTypeStrings] jget MAX_CHAR_COLUMN]] append [$entryData jget TIMECREATED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [$entryData jget LASTMODIFIED]] append [[my jget sqlTypeStrings] jget MAX_BIG_INT_UNSIGNED_NOT_NULL]] append [[my jget sqlStrings] jget PRIMARY_KEY]] append [::UserData::staticGet_USERNAME]] append [[my jget sqlStrings] jget END]
        return [jstr $stringBuffer]
    }
    
    method createTable {args} {
        if {[llength $args] == 0} {
        return [my [jsupermethod [self class] createTable] [my createTableStatement]]
            return
        }
        return [next {*}$args]
    }
    

    method dropTable {} {
        return [my [jsupermethod [self class] dropTable]]
    }
}
jregisterclass {org.allbinary.data.tables.user.UserEntity} ::UserEntity {::UserEntityInterface}

namespace eval ::UserEntity {
}


