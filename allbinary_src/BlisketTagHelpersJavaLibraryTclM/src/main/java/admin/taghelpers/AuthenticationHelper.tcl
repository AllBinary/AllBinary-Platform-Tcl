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

if {[info object isa class ::AuthenticationHelper]} {
    oo::define ::AuthenticationHelper superclass ::TagHelper
} else {
oo::class create ::AuthenticationHelper {
    superclass ::TagHelper
}
}

oo::define ::AuthenticationHelper {
    method initDefaults_AuthenticationHelper {} {
        my variable logUtil weblisketSession authenticated sessionUserName role timeout attemptsInteger
        set logUtil {}
        set weblisketSession {}
        set authenticated {}
        set sessionUserName {}
        set role {}
        set timeout {}
        set attemptsInteger {}
    }
    method initFields_AuthenticationHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_AuthenticationHelper
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {HashMap PageContext}]} {
                lassign $jctorArgs hashMap pageContext
                lappend jctorCalls [list jctor_AuthenticationHelper_1 {*}$jctorArgs]
                set jctorArgs [list $hashMap [$pageContext getRequest]]
                continue
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {HashMap HttpServletRequest}]} {
                lassign $jctorArgs hashMap httpServletRequest
                lappend jctorCalls [list jctor_AuthenticationHelper_2 {*}$jctorArgs]
                next 
                my initFields_AuthenticationHelper
                break
            }
            ::error "No matching AuthenticationHelper constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_AuthenticationHelper_1 {hashMap pageContext} {
        
    }
    
    method jctor_AuthenticationHelper_2 {hashMap httpServletRequest} {
        my jset weblisketSession [::WeblisketSession new $hashMap $httpServletRequest]
        my getFormData
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATION]]} {
            [my jget logUtil] putF [my outputSessionInfo] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method getFormData {} {
        my variable weblisketSession
        my jset authenticated [$weblisketSession getAuthentication]
        my jset sessionUserName [$weblisketSession getUserName]
        my jset role [$weblisketSession getRole]
        my jset attemptsInteger [$weblisketSession getAttempts]
        my jset timeout [$weblisketSession getTimeout]
    }
    

    method invalidateSession {} {
        try {
            [my jget weblisketSession] clear
            return [::TagSupport::staticGet_EVAL_BODY_INCLUDE]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATIONERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "invalidateSession()" $e
            }
            return {}
        }
    }
    

    method isSessionOld {} {
        my variable logUtil role
        if {[expr {$role ne {}}]} {
            set timeCreated [[my jget weblisketSession] getCreationTime]
            set sessionTimout [$role getSessionTimeout]
            set calendar [::Calendar::getInstance]
            set timeFirst [jlong [expr {[$calendar getTimeInMillis] - $sessionTimout}]]
            if {[expr {$timeFirst > $timeCreated}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATION]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "Session Is Old - Timeout: "
                    $stringBuffer appendlong $sessionTimout
                    $stringBuffer append " Eval: "
                    $stringBuffer appendlong $timeFirst
                    $stringBuffer append " > "
                    $stringBuffer appendlong $timeCreated
                    $logUtil putF [jstr $stringBuffer] [self] "isSessionOld()"
                }
                return true
            }
        } else {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATION]]} {
                $logUtil putF "Role Is Not In Session" [self] "isSessionOld()"
            }
        }
        return [my isRarelyUsedSession]
    }
    

    method isRarelyUsedSession {} {
        my variable logUtil weblisketSession role
        if {[expr {$role ne {}}]} {
            set timeCreated [$weblisketSession getCreationTime]
            set lastAccess [$weblisketSession getLastAccessedTime]
            set inactivityAllowed [$role getSessionInactivityTimeout]
            set calendar [::Calendar::getInstance]
            set timeFirst [jlong [expr {[$calendar getTimeInMillis] - $lastAccess}]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATION]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Session Is Rarely Used - Timeout: "
                $stringBuffer appendlong $lastAccess
                $stringBuffer append " Eval: "
                $stringBuffer appendlong $timeFirst
                $stringBuffer append " > "
                $stringBuffer appendlong $inactivityAllowed
                $logUtil putF [jstr $stringBuffer] [self] "isRarelyUsedSession()"
            }
        } else {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATION]]} {
                $logUtil putF "Role Is Not In Session" [self] "isRarelyUsedSession()"
            }
        }
        return false
    }
    

    method validRole {} {
        try {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Trying New login<p/>"
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to set valid role"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATIONERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "validRole()" $e
            }
            return $error
        }
    }
    

    method invalidRole {} {
        try {
            [my jget weblisketSession] setAuthenticated false
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Sorry your username and password is invalid on this page. "
            $stringBuffer append "Trying New login<p/>"
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to set role invalid"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATIONERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "invalidRole()" $e
            }
            return $error
        }
    }
    

    method isAuthenticated {} {
        if {[[::BooleanUtil::getInstance] getFromString [my jget authenticated]]} {
            return true
        } else {
            return false
        }
    }
    

    method isAuthenticationSessionValid {roles} {
        my variable logUtil sessionUserName role
        try {
            if {[expr {$role ne {}}]} {
                if {[my isAuthenticated]} {
                    if {[expr {$sessionUserName ne {}}]} {
                        set basicUserRole [$role getBasicUserRole]
                        set basicUserRoleArray [$roles toArray]
                        set size [$basicUserRoleArray length]
                        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                            set mustBeOfRole [$basicUserRoleArray get $index]
                            if {[jequals $basicUserRole $mustBeOfRole]} {
                                if {[jequals $basicUserRole [[::UserRoleFactory::getInstance] jget CUSTOMER]]} {
                                    set userEntityInterface [::UserEntityFactory::getInstance]
                                    set userInterface [$userEntityInterface getUser $sessionUserName]
                                    if {[expr {![junbox [$userInterface isSessionValid] booleanValue]}]} {
                                        return false
                                    }
                                }
                                return true
                            }
                        }
                    }
                    return false
                }
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATION]]} {
                    $logUtil putF "Role Is Not In Session" [self] "isAuthenticationSessionValid()"
                }
            }
            return false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATIONERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "isAuthenticatedSessionValid()" $e
            }
            return false
        }
    }
    

    method nextAttempt {} {
        my variable weblisketSession attemptsInteger
        if {[expr {[expr {$attemptsInteger ne {}}] && [expr {[junbox $attemptsInteger intValue] > 0}]}]} {
            $weblisketSession setAttempts [jint [expr {[junbox $attemptsInteger intValue] + 1}]]
        } else {
            $weblisketSession setAttempts 1
        }
    }
    

    method processIfNewLogin {userName password} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATIONERROR]]} {
                $logUtil putF [string cat "Starting: " $userName] [self] "processIfNewLogin()"
            }
            if {[expr {[expr {[expr {[expr {$userName ne {}}] && [expr {[jcompareto $userName [[::StringUtil::getInstance] jget EMPTY_STRING]] != 0}]}] && [expr {$password ne {}}]}] && [expr {[jcompareto $password [[::StringUtil::getInstance] jget EMPTY_STRING]] != 0}]}]} {
                set login {}
                set userEntityInterface [::UserEntityFactory::getInstance]
                set login [$userEntityInterface login $userName $password]
                if {[expr {[jcompareto $login [::GLOBALS2::staticGet_LOGINSUCCESS]] == 0}]} {
                    set userInterface [$userEntityInterface getUser $userName]
                    if {[junbox [$userInterface isSessionValid] booleanValue]} {
                        [my jget weblisketSession] setAttempts 0
                        return true
                    }
                }
                my nextAttempt
                return false
            }
            my nextAttempt
            return false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATIONERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "processIfNewLogin()" $e
            }
            return false
        }
    }
    

    method processInvalidation {} {
        try {
            if {[[::BooleanUtil::getInstance] getFromString [my jget timeout]]} {
                my invalidateSession
                return true
            }
            if {1} {
                [my jget weblisketSession] setTimeout [[::BooleanFactory::getInstance] jget TRUE_STRING]
                return false
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATIONERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "processInvalidation()" $e
            }
            return false
        }
    }
    

    method outputSessionInfo {} {
        my variable weblisketSession role
        try {
            set calendar [::Calendar::getInstance]
            set timeCreated [$weblisketSession getCreationTime]
            set stringBuffer [::StringMaker new]
            set lastAccess [$weblisketSession getLastAccessedTime]
            $stringBuffer append [string cat [string cat "Time Since Last Access: " [jstr [jlong [expr {[$calendar getTimeInMillis] - $lastAccess}]]]] "<br/>\n"]
            if {[expr {$role ne {}}]} {
                $stringBuffer append "Auth: "
                $stringBuffer append [my jget authenticated]
                $stringBuffer append " UserName: "
                $stringBuffer append [my jget sessionUserName]
                $stringBuffer append " Role: "
                $stringBuffer append [jstr $role]
                $stringBuffer append "<br/>\n"
                $stringBuffer append "Time Left: "
                $stringBuffer appendlong [jlong [expr {[$role getSessionTimeout] - [jlong [expr {[$calendar getTimeInMillis] - $timeCreated}]]}]]
                $stringBuffer append "<br/>\n"
                $stringBuffer append "Inactivity Time Allowed: "
                $stringBuffer appendlong [$role getSessionTimeout]
                $stringBuffer append "<br/>\n"
                $stringBuffer append "Inactivity Time Allowed: "
                $stringBuffer appendlong [$role getSessionInactivityTimeout]
                $stringBuffer append "<br/>\n"
            } else {
                $stringBuffer append "Role Is Not Set<br/>\n"
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return "Error"
        }
    }
    

    method getRole {} {
        return [my jget role]
    }
}
jregisterclass {admin.taghelpers.AuthenticationHelper} ::AuthenticationHelper

namespace eval ::AuthenticationHelper {
}


