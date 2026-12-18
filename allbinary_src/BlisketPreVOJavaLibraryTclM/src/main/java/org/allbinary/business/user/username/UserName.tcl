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
# package org.allbinary.business.user.username

if {[info object isa class ::UserName]} {
    oo::define ::UserName superclass ::JObject
} else {
oo::class create ::UserName {
    superclass ::JObject
}
}

oo::define ::UserName {
    method initDefaults_UserName {} {
        my variable logUtil userName
        set logUtil {}
        set userName {}
    }
    method initFields_UserName {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    
    constructor {args} {
        my initDefaults_UserName
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_UserName_1 {*}$jctorArgs]
                next 
                my initFields_UserName
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_UserName_2 {*}$jctorArgs]
                next 
                my initFields_UserName
                break
            }
            ::error "No matching UserName constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_UserName_1 {} {
    }
    
    method jctor_UserName_2 {hashMap} {
        my jset userName [$hashMap get [::UserData::staticGet_USERNAME]]
    }
    
    method isValid {args} {
        if {[llength $args] == 0} {
        try {
            return [my isValid [my jget userName]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put "Failed to validate form" [self] "isUserNameValid()" $e
            }
            return false
        }
            return
        }
        if {[llength $args] == 1} {
            lassign $args aUserName
        my variable logUtil
        set commonStrings [::CommonStrings::getInstance]
        try {
            set booleanFactory [::BooleanFactory::getInstance]
            set valid [$booleanFactory jget TRUE]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VALIDATION]]} {
                $logUtil putF [string cat "UserName: " $aUserName] [self] [$commonStrings jget IS_VALID]
            }
            if {[expr {![[::StringValidationUtil::getInstance] isValidRequired $aUserName 5 [::UserData::staticGet_MAXLEN]]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VALIDATION]]} {
                    $logUtil putF "UserName is invalid" [self] [$commonStrings jget IS_VALID]
                }
                set valid [$booleanFactory jget FALSE]
            }
            return $valid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put "Failed to validate form" [self] [$commonStrings jget IS_VALID] $e
            }
            return false
        }
            return
        }
        return [next {*}$args]
    }
    

    method get {} {
        return [my jget userName]
    }
    
    
}
jregisterclass {org.allbinary.business.user.username.UserName} ::UserName

namespace eval ::UserName {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::UserName new]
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
        return [::UserName::staticGet_instance]
    }
    proc getValidationInfo {aUserName} {
        if {[expr {![[::StringValidationUtil::getInstance] isValidRequired $aUserName 5 [::UserData::staticGet_MAXLEN]]}]} {
            return "Please enter a User Name with more than 5 characters.<br/>"
        }
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
}


