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
# package admin.taghelpers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TagHelper}

if {[info object isa class ::AuthenticationRequestHelper]} {
    oo::define ::AuthenticationRequestHelper superclass ::TagHelper
} else {
oo::class create ::AuthenticationRequestHelper {
    superclass ::TagHelper
}
}

oo::define ::AuthenticationRequestHelper {
    method initDefaults_AuthenticationRequestHelper {} {
        my variable logUtil abeClientInformation weblisketSession request
        set logUtil {}
        set abeClientInformation {}
        set weblisketSession {}
        set request {}
    }
    method initFields_AuthenticationRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_AuthenticationRequestHelper
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {HashMap PageContext}]} {
                lassign $jctorArgs hashMap pageContext
                lappend jctorCalls [list jctor_AuthenticationRequestHelper_1 {*}$jctorArgs]
                next 
                my initFields_AuthenticationRequestHelper
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {HashMap HttpServletRequest}]} {
                lassign $jctorArgs hashMap httpServletRequest
                lappend jctorCalls [list jctor_AuthenticationRequestHelper_2 {*}$jctorArgs]
                next 
                my initFields_AuthenticationRequestHelper
                break
            }
            ::error "No matching AuthenticationRequestHelper constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_AuthenticationRequestHelper_1 {hashMap pageContext} {
        my jset weblisketSession [::WeblisketSession new $hashMap $pageContext]
        my jset request [$pageContext getRequest]
    }
    
    method jctor_AuthenticationRequestHelper_2 {hashMap httpServletRequest} {
        my jset weblisketSession [::WeblisketSession new $hashMap $httpServletRequest]
        my jset request $httpServletRequest
    }
    

    method generateNewPassword {} {
        my variable weblisketSession
        if {[expr {[expr {$weblisketSession ne {}}] && [expr {[$weblisketSession getId] ne {}}]}]} {
            set startIndex [[$weblisketSession getId] length]
            if {[expr {$startIndex >= 8}]} {
                return [[$weblisketSession getId] substring [jint [expr {$startIndex - 8}]]]
            } else {
                ::error [jexception Exception "Error Generating New Password"]
            }
        } else {
            ::error [jexception Exception "No Session Available For Generating New Password"]
        }
    }
    

    method newPassword {} {
        my variable logUtil request
        try {
            set userName [$request getParameter [::WeblisketSessionData::staticGet_REMOVABLEUSERNAME]]
            set email [$request getParameter [::UserData::staticGet_MAINEMAIL]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                $logUtil putF [string cat "Generating New Password For: " $userName] [self] "newPassword()"
            }
            set userEntityInterface [::UserEntityFactory::getInstance]
            set userInterface [$userEntityInterface getUser $userName]
            if {[expr {[[$userInterface getMainEmail] compareTo $email] != 0}]} {
                if {[expr {[expr {[$userInterface getSecondaryEmail] ne {}}] && [expr {[[$userInterface getSecondaryEmail] compareTo $email] != 0}]}]} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                        $logUtil putF "Requested Email Is Not In User Profile" [self] "newPassword()"
                    }
                    return false
                }
            }
            set newPassword [my generateNewPassword]
            $userInterface setPassword $newPassword
            set newPasswordHashMap [$userInterface toPasswordHashMap]
            [::UserEntityFactory::getInstance] update $userName $newPasswordHashMap
            [::NewPasswordEmail new [my jget abeClientInformation] $userInterface $newPassword] process
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                $logUtil putF [string cat "Generated New Password For: " $userName] [self] "newPassword()"
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "newPassword()" $e
            }
            return false
        }
    }
    

    method changePassword {} {
        my variable logUtil request
        try {
            set userName [$request getParameter [::WeblisketSessionData::staticGet_REMOVABLEUSERNAME]]
            set passwordString [$request getParameter [::WeblisketSessionData::staticGet_REMOVABLEPASSWORD]]
            set newPassword [$request getParameter [::WeblisketSessionData::staticGet_REMOVABLENEWPASSWORD]]
            set newReenteredPassword [$request getParameter [::WeblisketSessionData::staticGet_REMOVABLEREENTERNEWPASSWORD]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                $logUtil putF [string cat "Changing Password For User: " $userName] [self] "changePassword()"
            }
            set password [::Password new $newPassword]
            if {[expr {![junbox [$password isValid] booleanValue]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                    $logUtil putF "New Password Is Not Valid" [self] "changePassword()"
                }
                return false
            }
            if {[expr {[jcompareto $newPassword $newReenteredPassword] != 0}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                    $logUtil putF "New Password Fields Do Not Match" [self] "changePassword()"
                }
                return false
            }
            set sessionPassword [[my jget weblisketSession] getPassword]
            set userEntityInterface [::UserEntityFactory::getInstance]
            set userInterface [$userEntityInterface getUser $userName]
            set login [$userEntityInterface login $userName $passwordString]
            if {[expr {[jcompareto $login [::GLOBALS2::staticGet_LOGINSUCCESS]] == 0}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                    $logUtil putF "Authentication Successful" [self] "changePassword()"
                }
                set newPasswordHashMap [$password toHashMap {}]
                [::UserEntityFactory::getInstance] update $userName $newPasswordHashMap
                [::NewPasswordEmail new [my jget abeClientInformation] $userInterface $newPassword] process
                return true
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                $logUtil putF "Authentication Failed" [self] "changePassword()"
            }
            return false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                $logUtil put "Authentication Failed" [self] "changePassword()" $e
            }
            return false
        }
    }
    

    method isRoleValid {userName password roles} {
        my variable logUtil request
        try {
            set userEntityInterface [::UserEntityFactory::getInstance]
            set userInterface [$userEntityInterface getUser $userName]
            if {[expr {[$userInterface getRole] eq {}}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                    $logUtil putF [string cat [string cat [string cat "Role is null: " [jstr [$userInterface getRole]]] " Valid Roles: "] [jstr $roles]] [self] "isRoleValid()"
                }
                return false
            }
            set basicUserRoleArray [$roles toArray]
            set size [$basicUserRoleArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set nextRole [$basicUserRoleArray get $index]
                if {[jequals [[$userInterface getRole] getBasicUserRole] $nextRole]} {
                    $userInterface validateSession [my jget weblisketSession]
                    $request removeAttribute [::WeblisketSessionData::staticGet_REMOVABLEUSERNAME]
                    $request removeAttribute [::WeblisketSessionData::staticGet_REMOVABLEPASSWORD]
                    return true
                }
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Role is not valid: "
                $stringBuffer append [jstr [$userInterface getRole]]
                $stringBuffer append " Valid Roles: "
                $stringBuffer append [jstr $roles]
                $logUtil putF [jstr $stringBuffer] [self] "isRoleValid()"
            }
            return false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "isRoleValid()" $e
            }
            return false
        }
    }
}
jregisterclass {admin.taghelpers.AuthenticationRequestHelper} ::AuthenticationRequestHelper

namespace eval ::AuthenticationRequestHelper {
}


