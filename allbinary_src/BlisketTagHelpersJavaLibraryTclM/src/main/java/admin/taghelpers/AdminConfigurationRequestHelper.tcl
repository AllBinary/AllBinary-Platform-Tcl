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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ModifyTable}

if {[info object isa class ::AdminConfigurationRequestHelper]} {
    oo::define ::AdminConfigurationRequestHelper superclass ::ModifyTable
} else {
oo::class create ::AdminConfigurationRequestHelper {
    superclass ::ModifyTable
}
}

oo::define ::AdminConfigurationRequestHelper {
    method initDefaults_AdminConfigurationRequestHelper {} {
        my variable logUtil request
        set logUtil {}
        set request {}
    }
    method initFields_AdminConfigurationRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_AdminConfigurationRequestHelper
        next
        my initFields_AdminConfigurationRequestHelper
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget CONSTRUCTOR] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my jset request [$pageContext getRequest]
    }
    

    method insert {} {
        my variable logUtil
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF [[my jget commonStrings] jget START] [self] "insert()"
            }
            set success "Successfully inserted AdminConfiguration"
            set adminConfigurationInterface [::AdminConfiguration new [my jget request]]
            $adminConfigurationInterface write
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "insert()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to created AdminConfiguration"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "insert()" $e
            }
            return $error
        }
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success "Successfully deleted AdminConfiguration"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "delete()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to delete"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "delete()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    

    method update {} {
        my variable logUtil
        try {
            set success "Updated AdminConfiguration Successful"
            set adminConfigurationInterface [::AdminConfiguration new [my jget request]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "update()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to update"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "update()" $e
            }
            return $error
        }
    }
}
jregisterclass {admin.taghelpers.AdminConfigurationRequestHelper} ::AdminConfigurationRequestHelper

namespace eval ::AdminConfigurationRequestHelper {
}


