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

if {[info object isa class ::StoreFrontsHelper]} {
    oo::define ::StoreFrontsHelper superclass ::BasicTable
} else {
oo::class create ::StoreFrontsHelper {
    superclass ::BasicTable
}
}

oo::define ::StoreFrontsHelper {
    method initDefaults_StoreFrontsHelper {} {
        my variable logUtil portion commonPhoneStrings
        set logUtil {}
        set portion {}
        set commonPhoneStrings {}
    }
    method initFields_StoreFrontsHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        my jset commonPhoneStrings [::CommonPhoneStrings::getInstance]
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_StoreFrontsHelper
        next
        my initFields_StoreFrontsHelper
        my jset portion [::Portion new $hashMap]
    }
    

    method drop {} {
        my variable logUtil
        try {
            set success [[[::StoreFrontsEntityFactory::getInstance] getStoreFrontsEntityInstance] dropTable]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] [[my jget commonStrings] jget DROP]
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to drop storefronts table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget DROP] $e
            }
            return $error
        }
    }
    
    method create {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success [[[::StoreFrontsEntityFactory::getInstance] getStoreFrontsEntityInstance] createTable]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "create()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to create new storefronts table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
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
            set result [[::AbSqlTableUtil::getInstance] restoreTable [[::StoreFrontsEntityFactory::getInstance] getStoreFrontsEntityInstance] [my jget portion]]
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
            set result [[::AbSqlTableUtil::getInstance] backupTable [[::StoreFrontsEntityFactory::getInstance] getStoreFrontsEntityInstance]]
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
    

    method generateSelect {} {
        my variable logUtil
        try {
            set success [[::CommonSeps::getInstance] jget SPACE]
            set storeNamesVector [[[::StoreFrontsEntityFactory::getInstance] getStoreFrontsEntityInstance] getStoreFrontNames]
            set storeSelect [::HtmlSelect new [[::StringUtil::getInstance] jget EMPTY_STRING] [[my jget commonPhoneStrings] jget ONE] [[::StoreFrontData::getInstance] jget SELECTSTORENAME] [[::StringUtil::getInstance] jget EMPTY_STRING]]
            $storeSelect addAttribute [::StoreFrontsHelper::staticGet_CLASS] [::StoreFrontsHelper::staticGet_TEXT]
            set size [$storeNamesVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set storeName [$storeNamesVector get $index]
                $storeSelect addOption $storeName
            }
            set success [string cat $success [jstr $storeSelect]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "generateSelect()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to generate storefronts select"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "generateSelect()" $e
            }
            return $error
        }
    }
}
jregisterclass {admin.taghelpers.StoreFrontsHelper} ::StoreFrontsHelper

namespace eval ::StoreFrontsHelper {
    variable CLASSValue {}
    variable CLASSSet 0
    proc staticGet_CLASS {} {
        variable CLASSValue
        variable CLASSSet
        if {!$CLASSSet} {
            set CLASSSet 1
            set CLASSValue "class"
        }
        return $CLASSValue
    }
    proc staticSet_CLASS {value} {
        variable CLASSValue
        variable CLASSSet
        set CLASSSet 1
        set CLASSValue $value
    }
    variable TEXTValue {}
    variable TEXTSet 0
    proc staticGet_TEXT {} {
        variable TEXTValue
        variable TEXTSet
        if {!$TEXTSet} {
            set TEXTSet 1
            set TEXTValue "text"
        }
        return $TEXTValue
    }
    proc staticSet_TEXT {value} {
        variable TEXTValue
        variable TEXTSet
        set TEXTSet 1
        set TEXTValue $value
    }
}


