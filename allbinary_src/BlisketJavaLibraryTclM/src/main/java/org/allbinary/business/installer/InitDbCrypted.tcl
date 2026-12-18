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
# package org.allbinary.business.installer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbDatabaseManagement}

#Warning you must have sql root access
if {[info object isa class ::InitDbCrypted]} {
    oo::define ::InitDbCrypted superclass ::AbDatabaseManagement
} else {
oo::class create ::InitDbCrypted {
    superclass ::AbDatabaseManagement
}
}

oo::define ::InitDbCrypted {
    method initDefaults_InitDbCrypted {} {
        my variable logUtil userDbInitInfo inventoryDbInitInfo historyDbInitInfo staticpagesDbInitInfo logDbInitInfo SQL_FILE
        set logUtil {}
        set userDbInitInfo {}
        set inventoryDbInitInfo {}
        set historyDbInitInfo {}
        set staticpagesDbInitInfo {}
        set logDbInitInfo {}
        set SQL_FILE {}
    }
    method initFields_InitDbCrypted {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        my jset SQL_FILE "initWeblisket.sql"
        return
    }
    
    constructor {databaseConnectionInfoInterface} {
        my initDefaults_InitDbCrypted
        next $databaseConnectionInfoInterface
        my initFields_InitDbCrypted
    }
    

    method addUsers {} {
        my variable logUtil userDbInitInfo inventoryDbInitInfo historyDbInitInfo staticpagesDbInitInfo logDbInitInfo
        try {
            $logUtil putF [[my jget commonStrings] jget START] [self] [my jget METHOD_ADD_USERS]
            my jset userDbInitInfo [::UserDbInitInfo new]
            my jset inventoryDbInitInfo [::InventoryDbInitInfo new]
            my jset historyDbInitInfo [::HistoryDbInitInfo new]
            my jset staticpagesDbInitInfo [::StaticPagesDbInitInfo new]
            my jset logDbInitInfo [::LogDbInitInfo new]
            set CUSTOMERDB [$userDbInitInfo getName]
            set CUSTOMERDBUSER [$userDbInitInfo getUserName]
            set CUSTOMERDBPASSWORD [$userDbInitInfo getPassword]
            if {[expr {![my addDbUser $CUSTOMERDB $CUSTOMERDBUSER $CUSTOMERDBPASSWORD]}]} {
                $logUtil putF [string cat [jstr [my jget UNABLE_TO_CREATE_USER]] $CUSTOMERDBUSER] [self] [my jget METHOD_ADD_USERS]
                return false
            }
            set INVENTORYDB [$inventoryDbInitInfo getName]
            set INVENTORYDBUSER [$inventoryDbInitInfo getUserName]
            set INVENTORYDBPASSWORD [$inventoryDbInitInfo getPassword]
            if {[expr {![my addDbUser $INVENTORYDB $INVENTORYDBUSER $INVENTORYDBPASSWORD]}]} {
                $logUtil putF [string cat [jstr [my jget UNABLE_TO_CREATE_USER]] $INVENTORYDBUSER] [self] [my jget METHOD_ADD_USERS]
                return false
            }
            set HISTORYDB [$historyDbInitInfo getName]
            set HISTORYDBUSER [$historyDbInitInfo getUserName]
            set HISTORYDBPASSWORD [$historyDbInitInfo getPassword]
            if {[expr {![my addDbUser $HISTORYDB $HISTORYDBUSER $HISTORYDBPASSWORD]}]} {
                $logUtil putF [string cat [jstr [my jget UNABLE_TO_CREATE_USER]] $HISTORYDBUSER] [self] [my jget METHOD_ADD_USERS]
                return false
            }
            set STATICPAGESDB [$staticpagesDbInitInfo getName]
            set STATICPAGESDBUSER [$staticpagesDbInitInfo getUserName]
            set STATICPAGESDBPASSWORD [$staticpagesDbInitInfo getPassword]
            if {[expr {![my addDbUser $STATICPAGESDB $STATICPAGESDBUSER $STATICPAGESDBPASSWORD]}]} {
                $logUtil putF [string cat [jstr [my jget UNABLE_TO_CREATE_USER]] $STATICPAGESDBUSER] [self] [my jget METHOD_ADD_USERS]
                return false
            }
            set LOGDB [$logDbInitInfo getName]
            set LOGDBUSER [$logDbInitInfo getUserName]
            set LOGDBPASSWORD [$logDbInitInfo getPassword]
            if {[expr {![my addDbUser $LOGDB $LOGDBUSER $LOGDBPASSWORD]}]} {
                $logUtil putF [string cat [jstr [my jget UNABLE_TO_CREATE_USER]] $LOGDBUSER] [self] [my jget METHOD_ADD_USERS]
                return false
            }
            $logUtil putF [[my jget commonStrings] jget END] [self] [my jget METHOD_ADD_USERS]
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [my jget METHOD_ADD_USERS] $e
            return true
        }
    }
    

    method addDatabases {} {
        my variable logUtil userDbInitInfo inventoryDbInitInfo historyDbInitInfo staticpagesDbInitInfo logDbInitInfo
        try {
            $logUtil putF [[my jget commonStrings] jget START] [self] [my jget METHOD_ADD_DATABASES]
            my jset userDbInitInfo [::UserDbInitInfo new]
            my jset inventoryDbInitInfo [::InventoryDbInitInfo new]
            my jset historyDbInitInfo [::HistoryDbInitInfo new]
            my jset staticpagesDbInitInfo [::StaticPagesDbInitInfo new]
            my jset logDbInitInfo [::LogDbInitInfo new]
            set CUSTOMERDB [$userDbInitInfo getName]
            if {[expr {![my addDb $CUSTOMERDB]}]} {
                $logUtil putF [string cat [jstr [my jget UNABLE_TO_CREATE_DATABASE]] $CUSTOMERDB] [self] [my jget METHOD_ADD_DATABASES]
                return false
            }
            set INVENTORYDB [$inventoryDbInitInfo getName]
            if {[expr {![my addDb $INVENTORYDB]}]} {
                $logUtil putF [string cat [jstr [my jget UNABLE_TO_CREATE_DATABASE]] $INVENTORYDB] [self] [my jget METHOD_ADD_DATABASES]
                return false
            }
            set HISTORYDB [$historyDbInitInfo getName]
            if {[expr {![my addDb $HISTORYDB]}]} {
                $logUtil putF [string cat [jstr [my jget UNABLE_TO_CREATE_DATABASE]] $HISTORYDB] [self] [my jget METHOD_ADD_DATABASES]
                return false
            }
            set STATICPAGESDB [$staticpagesDbInitInfo getName]
            if {[expr {![my addDb $STATICPAGESDB]}]} {
                $logUtil putF [string cat [jstr [my jget UNABLE_TO_CREATE_DATABASE]] $STATICPAGESDB] [self] [my jget METHOD_ADD_DATABASES]
                return false
            }
            set LOGDB [$logDbInitInfo getName]
            if {[expr {![my addDb $LOGDB]}]} {
                $logUtil putF [string cat [jstr [my jget UNABLE_TO_CREATE_DATABASE]] $LOGDB] [self] [my jget METHOD_ADD_DATABASES]
                return false
            }
            set file [[::FileFactory::getInstance] getInstance [my jget SQL_FILE]]
            $file createNewFile
            set idOutData [[::DataOutputStreamFactory::getInstance] getInstanceForAbFile $file]
            $idOutData writeBytes [jstr [my jget sqlCommandLog]]
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [my jget METHOD_ADD_DATABASES] $e
            return true
        }
    }
    

    method addTables {} {
        my variable logUtil
        try {
            set stringBuffer [::StringMaker new]
            $logUtil putF [[my jget commonStrings] jget START] [self] [my jget METHOD_ADD_TABLES]
            $stringBuffer append [[::UserEntityFactory::getInstance] createTable]
            $stringBuffer append [[[::StoreFrontsEntityFactory::getInstance] getStoreFrontsEntityInstance] createTable]
            $stringBuffer append [[[::BillingAddressesEntityFactory::getInstance] getInstance [[my jget stringUtil] jget EMPTY_STRING]] createTable]
            $stringBuffer append [[[::ShippingAddressesEntityFactory::getInstance] getInstance [[my jget stringUtil] jget EMPTY_STRING]] createTable]
            $stringBuffer append [[[::PaymentEntityFactory::getInstance] getPaymentEntityInstance] createTable]
            $stringBuffer append [[[::QuoteRequestEntityFactory::getInstance] getQuoteRequestEntityInstance] createTable]
            $stringBuffer append [[::OrderHistoryEntityFactory::getInstance] createTable]
            $stringBuffer append [[::OrderItemsEntityFactory::getInstance] createTable]
            $stringBuffer append [[[::TransactionEntityFactory::getInstance] getTransactionEntityInstance] createTable]
            $stringBuffer append [[[::TransactionResultEntityFactory::getInstance] getTransactionResultEntityInstance] createTable]
            $stringBuffer append [[::PaymentGatewayEntityFactory::getInstance] createTable]
            $stringBuffer append [[[::InventoryEntityFactory::getInstance] getInventoryEntityInstance] createTable]
            $stringBuffer append [[::InitInfoEntity new] createTable]
            $stringBuffer append [[[::LogTableEntityFactory::getInstance] getLogTableEntityInstance] createTable]
            $stringBuffer append [[[::StaticPagesEntityFactory::getInstance] getStaticPagesEntityInstance] createTable]
            $stringBuffer append [[::TransformInfoEntityBuilder::getInstance] createTable]
            $logUtil putF [string cat [jstr [my jget ADD_TABLES_RESULTS_LABEL]] [jstr $stringBuffer]] [self] [my jget METHOD_ADD_TABLES]
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [my jget METHOD_ADD_TABLES] $e
            return false
        }
    }
}
jregisterclass {org.allbinary.business.installer.InitDbCrypted} ::InitDbCrypted

namespace eval ::InitDbCrypted {
}


