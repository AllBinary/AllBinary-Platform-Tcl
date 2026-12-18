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

if {[info object isa class ::QuoteHelper]} {
    oo::define ::QuoteHelper superclass ::BasicTable
} else {
oo::class create ::QuoteHelper {
    superclass ::BasicTable
}
}

oo::define ::QuoteHelper {
    method initDefaults_QuoteHelper {} {
        my variable logUtil abeClientInformation weblisketSession storeFrontInterface portion
        set logUtil {}
        set abeClientInformation {}
        set weblisketSession {}
        set storeFrontInterface {}
        set portion {}
    }
    method initFields_QuoteHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_QuoteHelper
        next
        my initFields_QuoteHelper
        set storeName [$hashMap get [[::StoreFrontData::getInstance] jget NAME]]
        if {[expr {$storeName ne {}}]} {
            my jset storeFrontInterface [::StoreFrontFactory::getInstance $storeName]
        } else {
            my jset storeFrontInterface [::StoreFront new]
        }
        my jset weblisketSession [::WeblisketSession new $hashMap $pageContext]
        my jset portion [::Portion new $hashMap]
    }
    

    method emailUser {quoteRequest} {
        set user [[::UserEntityFactory::getInstance] getUser [$quoteRequest getUserName]]
        set userEmailSubject "Quote Request Receipt"
        set stringBuffer [::StringMaker new]
        $stringBuffer append "This is just a verification email. "
        $stringBuffer append "We usually respond to quote request within 24 hours."
        $stringBuffer append "\n\nThank You For Your Business."
        set userEmailTextBody [jstr $stringBuffer]
        set basicEmailInfo [::StoreEmailInfo new [my jget storeFrontInterface] $userEmailSubject $userEmailTextBody]
        set emailInfo [::EmailInfo new $basicEmailInfo]
        set userEmailEventHandler [[::UserEmailEventHandlerSingletons::getInstance] getInstance [my jget abeClientInformation] [::UserEmailEventNameData::staticGet_QUOTEREQUEST] $user]
        $userEmailEventHandler receiveEmailInfo [::UserEmailEventNameData::staticGet_QUOTEREQUEST] $emailInfo
    }
    

    method emailAdmins {quoteRequest} {
        my variable abeClientInformation storeFrontInterface
        set adminEmailSubject "Quote Request"
        set stringBuffer [::StringMaker new]
        $stringBuffer append "\nUserName: "
        $stringBuffer append [$quoteRequest getUserName]
        $stringBuffer append "\nProject Info: \n"
        $stringBuffer append [$quoteRequest getProjectInfo]
        $stringBuffer append "\nUser Comments: \n"
        $stringBuffer append [$quoteRequest getUserComments]
        $stringBuffer append "\nBudget: \n"
        $stringBuffer append [$quoteRequest getBudget]
        $stringBuffer append "\nTime Frame: \n"
        $stringBuffer append [$quoteRequest getTimeFrame]
        $stringBuffer append "\nComments: \n"
        $stringBuffer append [$quoteRequest getComments]
        set adminEmailTextBody [jstr $stringBuffer]
        set basicEmailInfo [::StoreEmailInfo new $storeFrontInterface $adminEmailSubject $adminEmailTextBody]
        set emailInfo [::EmailInfo new $basicEmailInfo]
        set storeAdminUserEmailEventHandler [[::AdminUserEmailEventHandlerSingletons::getInstance] getInstance $abeClientInformation [::UserEmailEventNameData::staticGet_QUOTEREQUEST]]
        set adminUserEmailEventHandler [[::StoreAdminUserEmailEventHandlerSingletons::getInstance] getInstance [::UserEmailEventNameData::staticGet_QUOTEREQUEST] $abeClientInformation $storeFrontInterface]
        $storeAdminUserEmailEventHandler receiveEmailInfo [::UserEmailEventNameData::staticGet_QUOTEREQUEST] $emailInfo
        $adminUserEmailEventHandler receiveEmailInfo [::UserEmailEventNameData::staticGet_QUOTEREQUEST] $emailInfo
    }
    

    method email {} {
        try {
            set quoteRequestEntity [[::QuoteRequestEntityFactory::getInstance] getQuoteRequestEntityInstance]
            set userName [[my jget weblisketSession] getUserName]
            set vector [$quoteRequestEntity getIds $userName]
            set id 0
            set size [$vector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set nextId [junbox [$vector get $index] intValue]
                if {[expr {$id < $nextId}]} {
                    set id $nextId
                }
            }
            set quoteRequest [$quoteRequestEntity get $userName $id]
            if {[expr {$quoteRequest ne {}}]} {
                my emailUser $quoteRequest
                my emailAdmins $quoteRequest
                return "Thank You For Your Business.<p/>"
            } else {
                ::error [jexception Exception "No Quote Request"]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGINGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "email" $e
            }
            return "Thank You For Your Business.<p>"
        }
    }
    

    method drop {} {
        my variable logUtil
        try {
            set success [[[::QuoteRequestEntityFactory::getInstance] getQuoteRequestEntityInstance] dropTable]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] [[my jget commonStrings] jget DROP]
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to drop QuoteRequest table"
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
            set success [[[::QuoteRequestEntityFactory::getInstance] getQuoteRequestEntityInstance] createTable]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "create()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to create new QuoteRequest table"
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
            set result [[::AbSqlTableUtil::getInstance] restoreTable [[::QuoteRequestEntityFactory::getInstance] getQuoteRequestEntityInstance] [my jget portion]]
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
            set result [[::AbSqlTableUtil::getInstance] backupTable [[::QuoteRequestEntityFactory::getInstance] getQuoteRequestEntityInstance]]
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
jregisterclass {admin.taghelpers.QuoteHelper} ::QuoteHelper

namespace eval ::QuoteHelper {
}


