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

if {[info object isa class ::ShippingAddressHelper]} {
    oo::define ::ShippingAddressHelper superclass ::BasicTable
} else {
oo::class create ::ShippingAddressHelper {
    superclass ::BasicTable
}
}

oo::define ::ShippingAddressHelper {
    method initDefaults_ShippingAddressHelper {} {
        my variable logUtil stringUtil weblisketSession request userName streetAddress portion
        set logUtil {}
        set stringUtil {}
        set weblisketSession {}
        set request {}
        set userName {}
        set streetAddress {}
        set portion {}
    }
    method initFields_ShippingAddressHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset stringUtil [::StringUtil::getInstance]
        
        
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_ShippingAddressHelper
        next
        my initFields_ShippingAddressHelper
        my jset request [$pageContext getRequest]
        my jset weblisketSession [::WeblisketSession new $hashMap $pageContext]
        my jset portion [::Portion new $hashMap]
        my getAddressForm
    }
    

    method getAddressForm {} {
        my variable request userName
        my jset userName [$request getParameter [::UserData::staticGet_USERNAME]]
        if {[expr {$userName eq {}}]} {
            my jset userName [$request getParameter [::WeblisketSessionData::staticGet_REMOVABLEUSERNAME]]
        }
        my jset streetAddress [::StreetAddress new $request]
    }
    

    method drop {} {
        my variable logUtil
        try {
            set success [[::ShippingAddressesEntity new [[my jget stringUtil] jget EMPTY_STRING]] drop]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] [[my jget commonStrings] jget DROP]
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to drop Admin table"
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
            set success [[::ShippingAddressesEntity new [[my jget stringUtil] jget EMPTY_STRING]] createTable]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "create()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to create user table"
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
            set result [[::AbSqlTableUtil::getInstance] restoreTable [::ShippingAddressesEntity new [[::StringUtil::getInstance] jget EMPTY_STRING]] [my jget portion]]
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
            set result [[::AbSqlTableUtil::getInstance] backupTable [::ShippingAddressesEntity new [[::StringUtil::getInstance] jget EMPTY_STRING]]]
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
    
    method insert {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success "Successfully Added Shipping Address"
            [[::ShippingAddressesEntityFactory::getInstance] getInstance [[my jget weblisketSession] getUserName]] add [my jget streetAddress]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "insert"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to add Shipping streetAddress"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "insert" $e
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
            set success "Successfully Updated Shipping Address"
            [[::ShippingAddressesEntityFactory::getInstance] getInstance [[my jget weblisketSession] getUserName]] update [my jget streetAddress]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF "Successfull update of a Users Shipping Address table" [self] "update()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed update of a Users Shipping Address Table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "update" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    

    method setToBillingAddress {} {
        my variable weblisketSession
        try {
            set streetAddress [[[::BillingAddressesEntityFactory::getInstance] getInstance [$weblisketSession getUserName]] getDefault]
            if {[expr {$streetAddress ne {}}]} {
                [[::ShippingAddressesEntityFactory::getInstance] getInstance [$weblisketSession getUserName]] add $streetAddress
            } else {
                return "No Billing Address"
            }
            return [[::StringUtil::getInstance] jget EMPTY_STRING]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed Setting Shipping address to Billing Address"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "setToBillingAddress()" $e
            }
            return $error
        }
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success "Successfully Removed Shipping Address"
            [[::ShippingAddressesEntityFactory::getInstance] getInstance [[my jget weblisketSession] getUserName]] remove [[my jget streetAddress] getId]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "remove()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to remove Shipping Address"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "remove()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method set {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success "Successfully Set Shipping Address"
            [[::ShippingAddressesEntityFactory::getInstance] getInstance [[my jget weblisketSession] getUserName]] setDefault [[my jget streetAddress] getId]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "set()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to set Shipping Address"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "set()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {admin.taghelpers.ShippingAddressHelper} ::ShippingAddressHelper

namespace eval ::ShippingAddressHelper {
}


