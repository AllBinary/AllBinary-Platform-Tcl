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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Table}

if {[info object isa class ::UserHelper]} {
    oo::define ::UserHelper superclass ::Table
} else {
oo::class create ::UserHelper {
    superclass ::Table
}
}

oo::define ::UserHelper {
    method initDefaults_UserHelper {} {
        my variable logUtil hashMap pageContext request path portion
        set logUtil {}
        set hashMap {}
        set pageContext {}
        set request {}
        set path {}
        set portion {}
    }
    method initFields_UserHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_UserHelper
        next
        my initFields_UserHelper
        my jset hashMap $hashMap
        my jset pageContext $pageContext
        my jset request [$pageContext getRequest]
        my jset path [string cat [::URLGLOBALS::getMainPath] [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]]
        my jset portion [::Portion new $hashMap]
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set requestHashMap [[::RequestParams new [my jget request]] toHashMap]
            set userName [::UserName new $requestHashMap]
            [::UserEntityFactory::getInstance] deleteWhere [::UserData::staticGet_USERNAME] [$userName get]
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Successfully Removed the user with "
            $stringBuffer append [::UserData::staticGet_USERNAME]
            $stringBuffer append "="
            $stringBuffer append [$userName get]
            $stringBuffer append " from to the user table"
            set success [jstr $stringBuffer]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "delete()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error [string cat [string cat "Failed to remove user with " [::UserData::staticGet_USERNAME]] " from User table"]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "delete()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method insert {args} {
        if {[llength $args] == 0} {
        my variable logUtil hashMap
        try {
            set userInterface [::NewUserFactory::getInstance [my jget request] $hashMap]
            set enable [$hashMap get [[::EntryData::getInstance] jget ENABLE]]
            if {[expr {![[::StringValidationUtil::getInstance] isEmpty $enable]}]} {
                $userInterface setEnable $enable
            }
            set values [$userInterface toVector]
            [::UserEntityFactory::getInstance] insert $values
            set success "New User Successfully added to the Users Table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "add()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to add User"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "add()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set user [::NewUserFactory::getInstance [my jget request] [my jget hashMap]]
            set values [$user toHashMap]
            [::UserEntityFactory::getInstance] update [$user getUserName] $values
            set success "New User Successfully added to the Users Table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "update()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to add User"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "update()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    

    method drop {} {
        my variable logUtil
        try {
            set success [[::UserEntityFactory::getInstance] dropTable]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                $logUtil putF $success [self] [[my jget commonStrings] jget DROP]
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to drop user table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget DROP] $e
            }
            return $error
        }
    }
    
    method create {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success [[::UserEntityFactory::getInstance] createTable]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                $logUtil putF $success [self] "create()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to create user table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "create()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    

    method restore {} {
        my variable logUtil
        try {
            set success "Restore Successful"
            set result [[::AbSqlTableUtil::getInstance] restoreTable [::UserEntityFactory::getInstance] [my jget portion]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "restore()"
            }
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to restore backup"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "restore()" $e
            }
            return $error
        }
    }
    

    method backup {} {
        my variable logUtil
        try {
            set success "Restore Successful"
            set result [[::AbSqlTableUtil::getInstance] backupTable [::UserEntityFactory::getInstance]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPER]]} {
                $logUtil putF $success [self] "backup()"
            }
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to make backup"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "backup()" $e
            }
            return $error
        }
    }
}
jregisterclass {admin.taghelpers.UserHelper} ::UserHelper

namespace eval ::UserHelper {
}


