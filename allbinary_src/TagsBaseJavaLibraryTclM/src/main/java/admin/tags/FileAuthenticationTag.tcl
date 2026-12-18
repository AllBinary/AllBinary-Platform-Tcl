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
# package admin.tags
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CustomTagSupport}

if {[info object isa class ::FileAuthenticationTag]} {
    oo::define ::FileAuthenticationTag superclass ::CustomTagSupport
} else {
oo::class create ::FileAuthenticationTag {
    superclass ::CustomTagSupport
}
}

oo::define ::FileAuthenticationTag {
    method initDefaults_FileAuthenticationTag {} {
        my variable logUtil attemptsInteger weblisketSession request command userName password newPassword authenticated sessionUserName role timeout roles
        set logUtil {}
        set attemptsInteger {}
        set weblisketSession {}
        set request {}
        set command {}
        set userName {}
        set password {}
        set newPassword {}
        set authenticated {}
        set sessionUserName {}
        set role {}
        set timeout {}
        set roles {}
    }
    method initFields_FileAuthenticationTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_FileAuthenticationTag
        next
        my initFields_FileAuthenticationTag
    }
    

    method setCommand {command} {
        my jset command $command
    }
    

    method setUserName {userName} {
        my jset userName $userName
    }
    

    method setPassword {value} {
        my jset password $value
    }
    

    method setNewPassword {value} {
        my jset newPassword $value
    }
    

    method setRoles {values} {
        my jset roles $values
    }
    

    method makeSessionValid {storedRole userName} {
        my variable weblisketSession request
        $weblisketSession setAuthenticated
        $weblisketSession setRole $storedRole
        $weblisketSession setUserName $userName
        $request removeAttribute [::WeblisketSessionData::staticGet_REMOVABLEUSERNAME]
        $request removeAttribute [::WeblisketSessionData::staticGet_REMOVABLEPASSWORD]
    }
    

    method getFormData {} {
        my variable weblisketSession
        my jset authenticated [$weblisketSession getAuthentication]
        my jset sessionUserName [$weblisketSession getUserName]
        my jset role [$weblisketSession getRole]
        my jset attemptsInteger [$weblisketSession getAttempts]
        my jset timeout [$weblisketSession getTimeout]
    }
    

    method nextAttempt {} {
        my variable attemptsInteger weblisketSession
        if {[expr {[expr {$attemptsInteger ne {}}] && [expr {[junbox $attemptsInteger intValue] > 0}]}]} {
            $weblisketSession setAttempts [jint [expr {[junbox $attemptsInteger intValue] + 1}]]
        } else {
            $weblisketSession setAttempts 1
        }
    }
    

    method changePassword {} {
        my variable weblisketSession request
        try {
            set userName [$request getParameter [::WeblisketSessionData::staticGet_REMOVABLEUSERNAME]]
            set password [$request getParameter [::WeblisketSessionData::staticGet_REMOVABLEPASSWORD]]
            set newPassword [$request getParameter [::WeblisketSessionData::staticGet_REMOVABLENEWPASSWORD]]
            set newReenteredPassword [$request getParameter [::WeblisketSessionData::staticGet_REMOVABLEREENTERNEWPASSWORD]]
            if {[expr {[jcompareto $newPassword $newReenteredPassword] != 0}]} {
                return false
            }
            set installerInfo [::InstallerInfo new]
            if {[$installerInfo isValid $userName $password]} {
                $installerInfo setPassword $newPassword
                $installerInfo write
                $weblisketSession setUserName $userName
                $weblisketSession setPassword $newPassword
                return true
            }
            return false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method invalidateSession {} {
        try {
            [my jget weblisketSession] clear
            return [junbox [::TagSupport::staticGet_EVAL_BODY_INCLUDE] intValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "invalidateSession()" $e
            }
            return [::TagSupport::staticGet_SKIP_BODY]
        }
    }
    

    method isSessionOld {} {
        my variable logUtil role
        try {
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
                    return [junbox true booleanValue]
                }
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATION]]} {
                    $logUtil putF "Role Is Not In Session" [self] "isSessionOld()"
                }
            }
            return [junbox [my isRarelyUsedSession] booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "isSessionOld()" $e
            }
            return false
        }
    }
    

    method isRarelyUsedSession {} {
        my variable logUtil weblisketSession role
        if {[expr {$role ne {}}]} {
            set timeCreated [$weblisketSession getCreationTime]
            set lastAccess [$weblisketSession getLastAccessedTime]
            set timePassed [$role getSessionInactivityTimeout]
            set calendar [::Calendar::getInstance]
            set timeFirst [jlong [expr {[$calendar getTimeInMillis] - $lastAccess}]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATION]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Session Is Rarely Used - Timeout: "
                $stringBuffer appendlong $lastAccess
                $stringBuffer append " Eval: "
                $stringBuffer appendlong $timeFirst
                $stringBuffer append " > "
                $stringBuffer appendlong $timePassed
                $logUtil putF [jstr $stringBuffer] [self] "isRarelyUsedSession()"
            }
        } else {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget AUTHENTICATION]]} {
                $logUtil putF "Role Is Not In Session" [self] "isRarelyUsedSession()"
            }
        }
        return false
    }
    

    method isRoleValid {} {
        try {
            my makeSessionValid [[::BasicUserRoleFactory::getInstance] jget INSTALLER] [my jget userName]
            return [junbox true booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "isRoleValid()" $e
            }
            return false
        }
    }
    

    method validRole {} {
        try {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Trying New login<p>"
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to set valid role"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "validRole()" $e
            }
            return $error
        }
    }
    

    method invalidRole {} {
        try {
            [my jget weblisketSession] setAuthenticated false
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Sorry your username and password is invalid on this page."
            $stringBuffer append "Trying New login<p>"
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to set role invalid"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "invalidRole()" $e
            }
            return $error
        }
    }
    

    method isAuthenticationSessionValid {} {
        my variable roles
        try {
            if {[[::BooleanUtil::getInstance] getFromString [my jget authenticated]]} {
                set size [$roles size]
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set mustBeOfRole [$roles get $index]
                    if {[expr {[expr {[my jget sessionUserName] ne {}}] && [jequals [my jget role] $mustBeOfRole]}]} {
                        return [junbox true booleanValue]
                    }
                }
                return [junbox false booleanValue]
            }
            return [junbox false booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "isAuthenticationSessionValid()" $e
            }
            return false
        }
    }
    

    method processIfNewLogin {} {
        my variable logUtil weblisketSession userName password
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                $logUtil putF [string cat [string cat [string cat "Starting for User: " $userName] " Attempt: "] [jstr [$weblisketSession getAttempts]]] [self] "processIfNewLogin()"
            }
            if {[expr {[expr {[expr {[expr {$userName ne {}}] && [expr {[jcompareto $userName [[::StringUtil::getInstance] jget EMPTY_STRING]] != 0}]}] && [expr {$password ne {}}]}] && [expr {[jcompareto $password [[::StringUtil::getInstance] jget EMPTY_STRING]] != 0}]}]} {
                set login {}
                set installerInfo [::InstallerInfo new]
                if {[$installerInfo isValid $userName $password]} {
                    set login [::GLOBALS2::staticGet_LOGINSUCCESS]
                } else {
                    set login [::GLOBALS2::staticGet_LOGINFAILED]
                }
                if {[expr {[jcompareto $login [::GLOBALS2::staticGet_LOGINSUCCESS]] == 0}]} {
                    $weblisketSession setAttempts 0
                    return [junbox true booleanValue]
                }
                my nextAttempt
                return [junbox false booleanValue]
            }
            my nextAttempt
            return [junbox false booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "processIfNewLogin()" $e
            }
            return false
        }
    }
    

    method processInvalidation {} {
        try {
            if {[[::BooleanUtil::getInstance] getFromString [my jget timeout]]} {
                my invalidateSession
                return [junbox true booleanValue]
            }
            if {1} {
                [my jget weblisketSession] setTimeout [[::BooleanFactory::getInstance] jget TRUE_STRING]
                return [junbox false booleanValue]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "isSetToInvalidate()" $e
            }
            return false
        }
    }
    

    method doStartTag {} {
        my variable logUtil command userName password
        try {
            set stringUtil [::StringUtil::getInstance]
            my jset request [[my jget pageContext] getRequest]
            my jset weblisketSession [::BasicWeblisketSession new [my jget pageContext]]
            my getFormData
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                $logUtil putF "Started" [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            if {[expr {$command ne {}}]} {
                if {[expr {[jcompareto $command [::GLOBALS2::staticGet_CHANGEPASSWORD]] == 0}]} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                        $logUtil putF "Change Password" [self] [[my jget tagStrings] jget DO_START_TAG]
                    }
                    if {[expr {![my changePassword]}]} {
                        [[my jget pageContext] getOut] print "Password Change Attempt Failed.<p>"
                        return [::CustomTagSupport::staticGet_EVAL_BODY_INCLUDE]
                    } else {
                        [[my jget pageContext] getOut] print "Password Changed Successfully.<p>"
                        return [::CustomTagSupport::staticGet_SKIP_BODY]
                    }
                } elseif {[expr {[jcompareto $command [::WeblisketSessionData::staticGet_INVALIDATESESSION]] == 0}]} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                        $logUtil putF "INVALIDATESESSION" [self] [[my jget tagStrings] jget DO_START_TAG]
                    }
                    return [my invalidateSession]
                } else {
                    if {[my isSessionOld]} {
                        if {[my processInvalidation]} {
                            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                                $logUtil putF "Processing Invalidation" [self] [[my jget tagStrings] jget DO_START_TAG]
                            }
                            [[my jget pageContext] getOut] print "Please login again.<p>"
                            if {[expr {[jcompareto $command [::GLOBALS2::staticGet_PROCESSBODYIFAUTHENTICATED]] == 0}]} {
                                return [::TagSupport::staticGet_SKIP_BODY]
                            } else {
                                return [::TagSupport::staticGet_EVAL_BODY_INCLUDE]
                            }
                        } else {
                            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                                $logUtil putF "Preparing session for invalidation" [self] [[my jget tagStrings] jget DO_START_TAG]
                            }
                            if {[expr {[jcompareto $command [::GLOBALS2::staticGet_PROCESSBODYIFAUTHENTICATED]] == 0}]} {
                                return [::TagSupport::staticGet_SKIP_BODY]
                            } else {
                                return [::TagSupport::staticGet_EVAL_BODY_INCLUDE]
                            }
                        }
                    }
                    if {[expr {[expr {[expr {[expr {[expr {$userName eq {}}] || [expr {[jcompareto $userName [$stringUtil jget EMPTY_STRING]] == 0}]}] && [expr {[expr {$password eq {}}] || [expr {[jcompareto $password [$stringUtil jget EMPTY_STRING]] == 0}]}]}] && [expr {[my jget roles] ne {}}]}] && [my isAuthenticationSessionValid]}]} {
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                            $logUtil putF "Authenticated session is valid" [self] [[my jget tagStrings] jget DO_START_TAG]
                        }
                        if {[expr {[jcompareto $command [::GLOBALS2::staticGet_PROCESSBODYIFAUTHENTICATED]] == 0}]} {
                            return [::TagSupport::staticGet_EVAL_BODY_INCLUDE]
                        } else {
                            return [::TagSupport::staticGet_SKIP_BODY]
                        }
                    }
                    if {[expr {[expr {[expr {$userName ne {}}] && [expr {$password ne {}}]}] && [my processIfNewLogin]}]} {
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                            $logUtil putF "Processing new login." [self] [[my jget tagStrings] jget DO_START_TAG]
                        }
                        if {[my isRoleValid]} {
                            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                                $logUtil putF "Role is valid - Processing new login" [self] [[my jget tagStrings] jget DO_START_TAG]
                            }
                            [[my jget pageContext] getOut] print [my validRole]
                            if {[expr {[jcompareto $command [::GLOBALS2::staticGet_PROCESSBODYIFAUTHENTICATED]] == 0}]} {
                                return [::CustomTagSupport::staticGet_EVAL_BODY_INCLUDE]
                            } else {
                                return [::CustomTagSupport::staticGet_SKIP_BODY]
                            }
                        } else {
                            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                                $logUtil putF "Role is not valid - Processing new login" [self] [[my jget tagStrings] jget DO_START_TAG]
                            }
                            [[my jget pageContext] getOut] print [my invalidRole]
                            if {[expr {[jcompareto $command [::GLOBALS2::staticGet_PROCESSBODYIFAUTHENTICATED]] == 0}]} {
                                return [::CustomTagSupport::staticGet_SKIP_BODY]
                            } else {
                                return [::CustomTagSupport::staticGet_EVAL_BODY_INCLUDE]
                            }
                        }
                    } else {
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                            $logUtil putF "Invalid Login" [self] [[my jget tagStrings] jget DO_START_TAG]
                        }
                        if {[expr {[expr {[expr {[expr {$userName ne {}}] && [expr {[jcompareto $userName [[::StringUtil::getInstance] jget EMPTY_STRING]] != 0}]}] && [expr {$password ne {}}]}] && [expr {[jcompareto $password [[::StringUtil::getInstance] jget EMPTY_STRING]] != 0}]}]} {
                            [[my jget pageContext] getOut] print "Sorry your username and/or password is invalid.<p>"
                        }
                    }
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                        set stringBuffer [::StringMaker new]
                        $stringBuffer append "Major authentication error - userName: "
                        $stringBuffer append $userName
                        $stringBuffer append " Password: "
                        $stringBuffer append $password
                        $stringBuffer append " Command: "
                        $stringBuffer append $command
                        $logUtil putF [jstr $stringBuffer] [self] [[my jget tagStrings] jget DO_START_TAG]
                    }
                    if {[expr {[jcompareto $command [::GLOBALS2::staticGet_PROCESSBODYIFAUTHENTICATED]] == 0}]} {
                        return [::TagSupport::staticGet_SKIP_BODY]
                    } else {
                        return [::TagSupport::staticGet_EVAL_BODY_INCLUDE]
                    }
                }
            }
            return [::CustomTagSupport::staticGet_SKIP_BODY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::AbResponseHandler::sendJspTagLicensingRedirect [my jget pageContext] $e
            return [::CustomTagSupport::staticGet_SKIP_BODY]
        }
    }
}
jregisterclass {admin.tags.FileAuthenticationTag} ::FileAuthenticationTag

namespace eval ::FileAuthenticationTag {
}


