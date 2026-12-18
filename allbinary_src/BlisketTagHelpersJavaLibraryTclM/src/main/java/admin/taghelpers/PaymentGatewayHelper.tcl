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

if {[info object isa class ::PaymentGatewayHelper]} {
    oo::define ::PaymentGatewayHelper superclass ::BasicTable
} else {
oo::class create ::PaymentGatewayHelper {
    superclass ::BasicTable
}
}

oo::define ::PaymentGatewayHelper {
    method initDefaults_PaymentGatewayHelper {} {
        my variable logUtil weblisketSession httpServletRequest portion
        set logUtil {}
        set weblisketSession {}
        set httpServletRequest {}
        set portion {}
    }
    method initFields_PaymentGatewayHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_PaymentGatewayHelper
        next
        my initFields_PaymentGatewayHelper
        try {
            my jset weblisketSession [::WeblisketSession new $hashMap $pageContext]
            my jset httpServletRequest [$pageContext getRequest]
            my jset portion [::Portion new $hashMap]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENTERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
            }
            ::error $e
        }
    }
    
    method insert {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set paymentGatewayInterface [[::PaymentGatewayInterfaceFactory new] getInstance [my jget httpServletRequest]]
            $paymentGatewayInterface setStoreName [[my jget weblisketSession] getStoreName]
            [::PaymentGatewayEntityFactory::getInstance] add $paymentGatewayInterface
            set success "Successfully Added New Payment Gateway"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "insert()"
            }
            return [string cat $success "<br/>"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to add"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "add()" $e
            }
            return [string cat [string cat [string cat [string cat $error "<br>"] "Exception: "] [jstr $e]] "<br>"]
        }
            return
        }
        return [next {*}$args]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set paymentGatewayInterface [[::PaymentGatewayInterfaceFactory new] getInstance [my jget httpServletRequest]]
            $paymentGatewayInterface setStoreName [[my jget weblisketSession] getStoreName]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Gateway Name: "
                $stringBuffer append [$paymentGatewayInterface getName]
                $stringBuffer append " HashMap="
                $stringBuffer append [jstr [$paymentGatewayInterface toHashMap true]]
                $logUtil putF [jstr $stringBuffer] [self] "update()"
            }
            [::PaymentGatewayEntityFactory::getInstance] update $paymentGatewayInterface
            set success "Successfully Updated Payment Gateway information"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "update()"
            }
            return [string cat $success "<br/>"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to update payment gateway information"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "update()" $e
            }
            return [string cat [string cat [string cat [string cat $error "<br/>"] "Exception: "] [jstr $e]] "<br/>"]
        }
            return
        }
        return [next {*}$args]
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set paymentGatewayInterface [[::PaymentGatewayInterfaceFactory new] getInstance [my jget httpServletRequest]]
            $paymentGatewayInterface setStoreName [[my jget weblisketSession] getStoreName]
            set storeName [$paymentGatewayInterface getStoreName]
            set gatewayName [$paymentGatewayInterface getName]
            [::PaymentGatewayEntityFactory::getInstance] remove $storeName [[::BasicPaymentTypeUtil::getInstance] get $gatewayName]
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Successfully Removed payment gateway where store name="
            $stringBuffer append $storeName
            $stringBuffer append " and gateway name="
            $stringBuffer append $gatewayName
            set success [jstr $stringBuffer]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "delete()"
            }
            return [string cat $success "<br/>"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to remove payment gateway from table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "remove()" $e
            }
            return [string cat [string cat [string cat [string cat $error "<br/>"] "Exception: "] [jstr $e]] "<br>"]
        }
            return
        }
        return [next {*}$args]
    }
    

    method drop {} {
        my variable logUtil
        try {
            set success [[::PaymentGatewayEntityFactory::getInstance] dropTable]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] [[my jget commonStrings] jget DROP]
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to drop payment transaction result table"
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
            set success [[::PaymentGatewayEntityFactory::getInstance] createTable]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "create()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to create payment transaction result table"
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
            set result [[::AbSqlTableUtil::getInstance] restoreTable [::PaymentGatewayEntityFactory::getInstance] [my jget portion]]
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
            set result [[::AbSqlTableUtil::getInstance] backupTable [::PaymentGatewayEntityFactory::getInstance]]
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
jregisterclass {admin.taghelpers.PaymentGatewayHelper} ::PaymentGatewayHelper

namespace eval ::PaymentGatewayHelper {
}


