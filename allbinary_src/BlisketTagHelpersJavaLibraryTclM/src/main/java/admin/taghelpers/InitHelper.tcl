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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicTable}

if {[info object isa class ::InitHelper]} {
    oo::define ::InitHelper superclass ::BasicTable
} else {
oo::class create ::InitHelper {
    superclass ::BasicTable
}
}

oo::define ::InitHelper {
    method initDefaults_InitHelper {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_InitHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_InitHelper
        next
        my initFields_InitHelper
    }
    

    method drop {} {
        try {
            if {[[::InitInfoEntity new] dropTable]} {
                return "Table Dropped Successfully"
            } else {
                return "Failed To Drop Table"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to drop log table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget DROP] $e
            }
            return $error
        }
    }
    

    method create {} {
        try {
            return [[::InitInfoEntity new] createTable]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to create new log table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "create()" $e
            }
            return $error
        }
    }
    

    method view {} {
        my variable logUtil
        try {
            set success "Fix Me"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "view()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to view Log table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            return $error
        }
    }
    

    method restore {} {
        my variable logUtil
        try {
            set success "Restore Successful"
            set result "Fix Me"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "restore()"
            }
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to restore backup"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "restore()" $e
            }
            return $error
        }
    }
    

    method backup {} {
        my variable logUtil
        try {
            set success "Restore Successful"
            set result "Fix Me"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "backup()"
            }
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to make backup"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "backup()" $e
            }
            return $error
        }
    }
}
jregisterclass {admin.taghelpers.InitHelper} ::InitHelper

namespace eval ::InitHelper {
}


