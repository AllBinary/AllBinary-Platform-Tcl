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
# package org.allbinary.business.user.password

if {[info object isa class ::Password]} {
    oo::define ::Password superclass ::JObject
} else {
oo::class create ::Password {
    superclass ::JObject
}
}

oo::define ::Password {
    method initDefaults_Password {} {
        my variable logUtil password
        set logUtil {}
        set password {}
    }
    method initFields_Password {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {password} {
        my initDefaults_Password
        next
        my initFields_Password
        my jset password $password
    }
    

    method set {value} {
        my jset password $value
    }
    

    method get {} {
        return [my jget password]
    }
    

    method isValid {} {
        my variable logUtil password
        set commonStrings [::CommonStrings::getInstance]
        try {
            set valid true
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VALIDATION]]} {
                $logUtil putF [string cat "Password: " $password] [self] [$commonStrings jget IS_VALID]
            }
            if {[expr {![[::StringValidationUtil::getInstance] isValidRequired $password 6 [::UserData::staticGet_MAXLEN]]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VALIDATION]]} {
                    $logUtil putF "Password is invalid" [self] [$commonStrings jget IS_VALID]
                }
                set valid false
            }
            return $valid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VALIDATIONERROR]]} {
                $logUtil put "Failed to validate form" "Password" [$commonStrings jget IS_VALID] $e
            }
            return false
        }
    }
    

    method getValidationInfo {} {
        if {[expr {![[::StringValidationUtil::getInstance] isValidRequired [my jget password] 6 [::UserData::staticGet_MAXLEN]]}]} {
            return "Please enter a Password with more than 6 characters.<br />"
        }
        set stringUtil [::StringUtil::getInstance]
        return [$stringUtil jget EMPTY_STRING]
    }
    

    method toVector {secret} {
        my variable password
        my jset password [[::StringUtil::getInstance] getNonNull $password]
        set random [[::Random new] nextInt [::SuperCrypt::staticGet_KEYMAX]]
        set vector [::BasicArrayListD new]
        $vector add [jstr $random]
        $vector add $secret
        $vector add [[::SuperCrypt new $random] encrypt $password]
        return $vector
    }
    

    method toHashMap {secret} {
        my variable password
        my jset password [[::StringUtil::getInstance] getNonNull $password]
        set values [[::StdUtil::getInstance] createHashMap]
        set random [[::Random new] nextInt [::SuperCrypt::staticGet_KEYMAX]]
        $values put [[::EntryData::getInstance] jget ENCRYPTION] [jstr $random]
        $values put [::UserData::staticGet_SECRET] $secret
        $values put [::UserData::staticGet_PASSWORD] [[::SuperCrypt new $random] encrypt $password]
        return $values
    }
}
jregisterclass {org.allbinary.business.user.password.Password} ::Password

namespace eval ::Password {
}


