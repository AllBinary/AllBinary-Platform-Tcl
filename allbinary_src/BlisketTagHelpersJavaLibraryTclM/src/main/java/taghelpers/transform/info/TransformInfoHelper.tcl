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
# package taghelpers.transform.info
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicTable}

if {[info object isa class ::TransformInfoHelper]} {
    oo::define ::TransformInfoHelper superclass ::BasicTable
} else {
oo::class create ::TransformInfoHelper {
    superclass ::BasicTable
}
}

oo::define ::TransformInfoHelper {
    method initDefaults_TransformInfoHelper {} {
        my variable logUtil portion
        set logUtil {}
        set portion {}
    }
    method initFields_TransformInfoHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_TransformInfoHelper
        next
        my initFields_TransformInfoHelper
        my jset portion [::Portion new $hashMap]
    }
    

    method drop {} {
        try {
            return [[::TransformInfoEntityBuilder::getInstance] dropTable]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to drop view info table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget DROP] $e
            }
            return $error
        }
    }
    
    method create {args} {
        if {[llength $args] == 0} {
        try {
            return [[::TransformInfoEntityBuilder::getInstance] createTable]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to create view info table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "create()" $e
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
            set result [[::AbSqlTableUtil::getInstance] restoreTable [::TransformInfoEntityBuilder::getInstance] [my jget portion]]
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
            set success "Backup Successful"
            set result [[::AbSqlTableUtil::getInstance] backupTable [::TransformInfoEntityBuilder::getInstance]]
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
jregisterclass {taghelpers.transform.info.TransformInfoHelper} ::TransformInfoHelper

namespace eval ::TransformInfoHelper {
}


