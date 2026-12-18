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

if {[info object isa class ::AuthenticationTag]} {
    oo::define ::AuthenticationTag superclass ::CustomTagSupport
} else {
oo::class create ::AuthenticationTag {
    superclass ::CustomTagSupport
}
}

oo::define ::AuthenticationTag {
    method initDefaults_AuthenticationTag {} {
        my variable logUtil command userName password newPassword roles propertiesHashMap
        set logUtil {}
        set command {}
        set userName {}
        set password {}
        set newPassword {}
        set roles {}
        set propertiesHashMap {}
    }
    method initFields_AuthenticationTag {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_AuthenticationTag
        next
        my initFields_AuthenticationTag
        set stringUtil [::StringUtil::getInstance]
        my jset userName [$stringUtil jget EMPTY_STRING]
        my jset password [$stringUtil jget EMPTY_STRING]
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
    

    method changePassword {} {
        try {
            set anyType [[::AuthenticationRequestHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "changePassword" {}]
            set result [$method invoke $anyType {}]
            return [junbox $result booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method newPassword {} {
        try {
            set anyType [[::AuthenticationRequestHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "newPassword" {}]
            set result [$method invoke $anyType {}]
            return [junbox $result booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method invalidateSession {} {
        try {
            set anyType [[::AuthenticationHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "invalidateSession" {}]
            set resultInteger [$method invoke $anyType {}]
            return [junbox $resultInteger intValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method isSessionOld {} {
        try {
            set anyType [[::AuthenticationHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set helperClass [jclassname $anyType]
            set method [$helperClass getMethod "isSessionOld" {}]
            set resultBoolean [$method invoke $anyType {}]
            return [junbox $resultBoolean booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method isRoleValid {} {
        my variable userName password roles
        try {
            set anyType [[::AuthenticationRequestHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set methodParams [jarrayfrom [list [jclassname $userName] [jclassname $password] [jclassname $roles]] {ClassOrInterfaceType}]
            set method [$addressHelperClass getMethod "isRoleValid" $methodParams]
            set methodArgs [jarrayfrom [list $userName $password $roles] {ClassOrInterfaceType}]
            set resultBoolean [$method invoke $anyType $methodArgs]
            return [junbox $resultBoolean booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method validRole {} {
        try {
            set anyType [[::AuthenticationHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "validRole" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method invalidRole {} {
        try {
            set anyType [[::AuthenticationHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "invalidRole" {}]
            set result [$method invoke $anyType {}]
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method isAuthenticationSessionValid {} {
        my variable roles
        try {
            set anyType [[::AuthenticationHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set methodParams [jarrayfrom [list [jclassname $roles]] {ClassOrInterfaceType}]
            set method [$addressHelperClass getMethod "isAuthenticationSessionValid" $methodParams]
            set methodArgs [jarrayfrom [list $roles] {ClassOrInterfaceType}]
            set resultBoolean [$method invoke $anyType $methodArgs]
            return [junbox $resultBoolean booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method processIfNewLogin {} {
        my variable userName password
        try {
            set anyType [[::AuthenticationHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set helperClass [jclassname $anyType]
            set methodParams [jarrayfrom [list [jclassname $userName] [jclassname $password]] {ClassOrInterfaceType}]
            set method [$helperClass getMethod "processIfNewLogin" $methodParams]
            set methodArgs [jarrayfrom [list $userName $password] {ClassOrInterfaceType}]
            set resultBoolean [$method invoke $anyType $methodArgs]
            return [junbox $resultBoolean booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method processInvalidation {} {
        try {
            set anyType [[::AuthenticationHelperFactory new] getInstance [my jget propertiesHashMap] [my jget pageContext]]
            set addressHelperClass [jclassname $anyType]
            set method [$addressHelperClass getMethod "processInvalidation" {}]
            set resultBoolean [$method invoke $anyType {}]
            return [junbox $resultBoolean booleanValue]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method doStartTag {} {
        my variable logUtil command userName password
        try {
            set stringUtil [::StringUtil::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                set request [[my jget pageContext] getRequest]
                set stringBuffer [::StringMaker new]
                $stringBuffer append " Request URI: "
                $stringBuffer append [$request getRequestURI]
                $logUtil putF [jstr $stringBuffer] [self] [[my jget tagStrings] jget DO_START_TAG]
            }
            if {[expr {$command ne {}}]} {
                my jset propertiesHashMap [[::StdUtil::getInstance] createHashMap]
                if {[expr {[jcompareto $command [::GLOBALS2::staticGet_NEWPASSWORD]] == 0}]} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                        $logUtil putF "New Password" [self] [[my jget tagStrings] jget DO_START_TAG]
                    }
                    if {[expr {![my newPassword]}]} {
                        [[my jget pageContext] getOut] print "New Password Request Failed.<p/>"
                        return [::CustomTagSupport::staticGet_EVAL_BODY_INCLUDE]
                    } else {
                        [[my jget pageContext] getOut] print "New Password Was Sent.<p/>"
                        return [::CustomTagSupport::staticGet_SKIP_BODY]
                    }
                } elseif {[expr {[jcompareto $command [::GLOBALS2::staticGet_CHANGEPASSWORD]] == 0}]} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                        $logUtil putF "Change Password" [self] [[my jget tagStrings] jget DO_START_TAG]
                    }
                    if {[expr {![my changePassword]}]} {
                        [[my jget pageContext] getOut] print "Password Change Attempt Failed.<p/>"
                        return [::CustomTagSupport::staticGet_EVAL_BODY_INCLUDE]
                    } else {
                        [[my jget pageContext] getOut] print "Password Changed Successfully.<p/>"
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
                        if {[expr {[expr {[expr {[expr {$userName ne {}}] && [expr {[jcompareto $userName [$stringUtil jget EMPTY_STRING]] != 0}]}] && [expr {$password ne {}}]}] && [expr {[jcompareto $password [$stringUtil jget EMPTY_STRING]] != 0}]}]} {
                            [[my jget pageContext] getOut] print "Sorry your username and/or password is invalid.<p/>"
                        }
                    }
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAG]]} {
                        $logUtil putF [jstr [[[[[[[::StringMaker new] append "Major authentication error - userName: "] append $userName] append " Password: "] append $password] append " Command: "] append $command]] [self] [[my jget tagStrings] jget DO_START_TAG]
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
jregisterclass {admin.tags.AuthenticationTag} ::AuthenticationTag

namespace eval ::AuthenticationTag {
}


