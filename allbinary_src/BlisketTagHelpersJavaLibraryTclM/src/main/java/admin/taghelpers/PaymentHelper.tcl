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

if {[info object isa class ::PaymentHelper]} {
    oo::define ::PaymentHelper superclass ::Table
} else {
oo::class create ::PaymentHelper {
    superclass ::Table
}
}

oo::define ::PaymentHelper {
    method initDefaults_PaymentHelper {} {
        my variable logUtil weblisketSession request value portion
        set logUtil {}
        set weblisketSession {}
        set request {}
        set value {}
        set portion {}
    }
    method initFields_PaymentHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_PaymentHelper
        next
        my initFields_PaymentHelper
        my jset request [$pageContext getRequest]
        my jset weblisketSession [::WeblisketSession new $hashMap $pageContext]
        my jset portion [::Portion new $hashMap]
        my getFormData
    }
    

    method getFormData {} {
        my jset value [[my jget request] getParameter "VALUE"]
    }
    
    method insert {args} {
        if {[llength $args] == 0} {
        my variable logUtil weblisketSession
        try {
            set success "Successfully Added Payment"
            set paymentEntity [[::PaymentEntityFactory::getInstance] getPaymentEntityInstance]
            set paymentInterface [::PaymentFactory::getInstance [my jget request]]
            $paymentEntity add [$weblisketSession getUserName] $paymentInterface
            $paymentEntity setDefault [$weblisketSession getUserName] [$paymentEntity getLastId [$weblisketSession getUserName]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "addPayment()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to add Payment"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "addPayment()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method select {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success "Successfully Selected Payment"
            set paymentEntity [[::PaymentEntityFactory::getInstance] getPaymentEntityInstance]
            $paymentEntity setDefault [[my jget weblisketSession] getUserName] [my jget value]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "selectPayment()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to select Payment"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "selectPayment()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        my variable logUtil weblisketSession
        try {
            set success "Successfully Removed Payment"
            set paymentEntity [[::PaymentEntityFactory::getInstance] getPaymentEntityInstance]
            $paymentEntity remove [$weblisketSession getUserName] [my jget value]
            set paymentInterface [$paymentEntity getDefault [$weblisketSession getUserName]]
            if {[expr {$paymentInterface eq {}}]} {
                $paymentEntity setDefault [$weblisketSession getUserName] [$paymentEntity getLastId [$weblisketSession getUserName]]
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "removePayment()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to remove Payment"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "removePayment()" $e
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
            set paymentEntity [[::PaymentEntityFactory::getInstance] getPaymentEntityInstance]
            set success [$paymentEntity dropTable]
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
            set paymentEntity [[::PaymentEntityFactory::getInstance] getPaymentEntityInstance]
            set success [$paymentEntity createTable]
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
            set result [[::AbSqlTableUtil::getInstance] restoreTable [[::PaymentEntityFactory::getInstance] getPaymentEntityInstance] [my jget portion]]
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
            set result [[::AbSqlTableUtil::getInstance] backupTable [[::PaymentEntityFactory::getInstance] getPaymentEntityInstance]]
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
    
    method update {args} {
        if {[llength $args] == 0} {
        return [[my jget commonStrings] jget NOT_IMPLEMENTED]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {admin.taghelpers.PaymentHelper} ::PaymentHelper

namespace eval ::PaymentHelper {
}


