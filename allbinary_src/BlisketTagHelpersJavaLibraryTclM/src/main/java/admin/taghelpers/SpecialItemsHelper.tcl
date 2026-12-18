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

if {[info object isa class ::SpecialItemsHelper]} {
    oo::define ::SpecialItemsHelper superclass ::BasicTable
} else {
oo::class create ::SpecialItemsHelper {
    superclass ::BasicTable
}
}

oo::define ::SpecialItemsHelper {
    method initDefaults_SpecialItemsHelper {} {
        my variable logUtil portion
        set logUtil {}
        set portion {}
    }
    method initFields_SpecialItemsHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_SpecialItemsHelper
        next
        my initFields_SpecialItemsHelper
        my jset portion [::Portion new $hashMap]
    }
    
    method create {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success [[[::SpecialItemsEntityFactory::getInstance] getSpecialItemsEntityInstance] createTable]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "create()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to create table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "create()" $e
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
            set success [[[::SpecialItemsEntityFactory::getInstance] getSpecialItemsEntityInstance] dropTable]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] [[my jget commonStrings] jget DROP]
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to drop pricing tables"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget DROP] $e
            }
            return $error
        }
    }
    

    method restore {} {
        my variable logUtil
        try {
            set success "Restore Successful"
            set result [[::AbSqlTableUtil::getInstance] restoreTable [[::SpecialItemsEntityFactory::getInstance] getSpecialItemsEntityInstance] [my jget portion]]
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
            set result [[::AbSqlTableUtil::getInstance] backupTable [[::SpecialItemsEntityFactory::getInstance] getSpecialItemsEntityInstance]]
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
jregisterclass {admin.taghelpers.SpecialItemsHelper} ::SpecialItemsHelper

namespace eval ::SpecialItemsHelper {
}


