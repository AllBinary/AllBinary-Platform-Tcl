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
# package org.allbinary.business.user.commerce.inventory.order.status

if {[info object isa class ::OrderStatusEmail]} {
    oo::define ::OrderStatusEmail superclass ::JObject
} else {
oo::class create ::OrderStatusEmail {
    superclass ::JObject
}
}

oo::define ::OrderStatusEmail {
    method initDefaults_OrderStatusEmail {} {
        my variable logUtil commonStrings abeClientInformation orderHistory storeFrontInterface user
        set logUtil {}
        set commonStrings {}
        set abeClientInformation {}
        set orderHistory {}
        set storeFrontInterface {}
        set user {}
    }
    method initFields_OrderStatusEmail {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        return
    }
    
    constructor {abeClientInformation orderHistory} {
        my initDefaults_OrderStatusEmail
        next
        my initFields_OrderStatusEmail
        my jset abeClientInformation $abeClientInformation
        my jset orderHistory $orderHistory
        set storeName [$orderHistory getStoreName]
        my jset storeFrontInterface [::StoreFrontFactory::getInstance $storeName]
        my jset user [[::UserEntityFactory::getInstance] getUser [$orderHistory getUserName]]
    }
    

    method process {} {
        my notifyStoreAdmin
        my notifyUser
    }
    

    method notifyStoreAdmin {} {
        my variable logUtil abeClientInformation orderHistory storeFrontInterface
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
                $logUtil putF "Order Email" [self] "emailStoreAdmin"
            }
            set adminEmailSubject [string cat [string cat "Order " [$orderHistory getStatus]] " Attempt"]
            set adminEmailTextBody [string cat [string cat [string cat "Order attempt: " [$orderHistory getId]] " Preprocessing by: "] [[my jget user] getUserName]]
            set adminBasicEmailInfo [::AdminEmailInfo new $adminEmailSubject $adminEmailTextBody]
            set storeAdminBasicEmailInfo [::StoreEmailInfo new $storeFrontInterface $adminEmailSubject $adminEmailTextBody]
            set storeAdminEmailInfo [::EmailInfo new $storeAdminBasicEmailInfo]
            set adminEmailInfo [::EmailInfo new $adminBasicEmailInfo]
            set userEmailEventNameData [::UserEmailEventNameData::getInstance [$orderHistory getStatus]]
            set adminUserEmailEventHandler [[::AdminUserEmailEventHandlerSingletons::getInstance] getInstance $abeClientInformation $userEmailEventNameData]
            set storeAdminUserEmailEventHandler [[::StoreAdminUserEmailEventHandlerSingletons::getInstance] getInstance $userEmailEventNameData $abeClientInformation $storeFrontInterface]
            $storeAdminUserEmailEventHandler receiveEmailInfo $userEmailEventNameData $storeAdminEmailInfo
            $adminUserEmailEventHandler receiveEmailInfo $userEmailEventNameData $adminEmailInfo
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGINGERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "emailAdmin" $e
            }
        }
    }
    

    method notifyUser {} {
        my variable logUtil orderHistory user
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
                $logUtil putF "Email User" [self] "notifyUser()"
            }
            set subject [string cat [string cat "Order " [$orderHistory getStatus]] " Attempt"]
            set textBody [string cat [string cat [string cat "Order attempt: " [$orderHistory getId]] " Preprocessing by: "] [$user getUserName]]
            set basicEmailInfo [::StoreEmailInfo new [my jget storeFrontInterface] $subject $textBody]
            set emailInfo [::EmailInfo new $basicEmailInfo]
            set userEmailEventNameData [::UserEmailEventNameData::getInstance [$orderHistory getStatus]]
            set userEmailEventHandler [[::UserEmailEventHandlerSingletons::getInstance] getInstance [my jget abeClientInformation] $userEmailEventNameData $user]
            $userEmailEventHandler receiveEmailInfo $userEmailEventNameData $emailInfo
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGINGERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "notifyUser" $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail} ::OrderStatusEmail

namespace eval ::OrderStatusEmail {
}


