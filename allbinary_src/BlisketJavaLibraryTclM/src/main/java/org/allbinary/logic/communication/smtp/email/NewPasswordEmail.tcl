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
# package org.allbinary.logic.communication.smtp.email

if {[info object isa class ::NewPasswordEmail]} {
    oo::define ::NewPasswordEmail superclass ::JObject
} else {
oo::class create ::NewPasswordEmail {
    superclass ::JObject
}
}

oo::define ::NewPasswordEmail {
    method initDefaults_NewPasswordEmail {} {
        my variable logUtil commonStrings abeClientInformation userInterface newPassword
        set logUtil {}
        set commonStrings {}
        set abeClientInformation {}
        set userInterface {}
        set newPassword {}
    }
    method initFields_NewPasswordEmail {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        return
    }
    
    constructor {abeClientInformation userInterface newPassword} {
        my initDefaults_NewPasswordEmail
        next
        my initFields_NewPasswordEmail
        my jset abeClientInformation $abeClientInformation
        my jset userInterface $userInterface
        my jset newPassword $newPassword
    }
    

    method process {} {
        my notifyStoreAdmin
        my notifyUser
    }
    

    method notifyStoreAdmin {} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
                $logUtil putF "notifyStoreAdmin" [self] "notifyStoreAdmin"
            }
            set emailSubject [string cat "New Password For User: " [[my jget userInterface] getUserName]]
            set emailBody [string cat "New Password: " [my jget newPassword]]
            set basicEmailInfo [::AdminEmailInfo new $emailSubject $emailBody]
            set emailInfo [::EmailInfo new $basicEmailInfo]
            set adminUserEmailEventHandler [[::AdminUserEmailEventHandlerSingletons::getInstance] getInstance [my jget abeClientInformation] [::UserEmailEventNameData::staticGet_NEWPASSWORD]]
            $adminUserEmailEventHandler receiveEmailInfo [::UserEmailEventNameData::staticGet_NEWPASSWORD] $emailInfo
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGINGERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "emailAdmin" $e
            }
        }
    }
    

    method notifyUser {} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
                $logUtil putF "Email User" [self] "notifyUser()"
            }
            set subject "New Password"
            set body [string cat "New Password: " [my jget newPassword]]
            set basicEmailInfo [::AdminEmailInfo new $subject $body]
            set emailInfo [::EmailInfo new $basicEmailInfo]
            set userEmailEventHandler [[::UserEmailEventHandlerSingletons::getInstance] getInstance [my jget abeClientInformation] [::UserEmailEventNameData::staticGet_NEWPASSWORD] [my jget userInterface]]
            $userEmailEventHandler receiveEmailInfo [::UserEmailEventNameData::staticGet_NEWPASSWORD] $emailInfo
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGINGERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "notifyUser" $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.email.NewPasswordEmail} ::NewPasswordEmail

namespace eval ::NewPasswordEmail {
}


