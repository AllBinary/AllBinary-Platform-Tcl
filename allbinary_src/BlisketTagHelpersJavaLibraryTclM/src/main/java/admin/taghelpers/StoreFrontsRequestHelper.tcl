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

if {[info object isa class ::StoreFrontsRequestHelper]} {
    oo::define ::StoreFrontsRequestHelper superclass ::ModifyTable
} else {
oo::class create ::StoreFrontsRequestHelper {
    superclass ::ModifyTable
}
}

oo::define ::StoreFrontsRequestHelper {
    method initDefaults_StoreFrontsRequestHelper {} {
        my variable logUtil abeClientInformation pageContext request weblisketSession storeName modifyingStoreFrontInterface portion
        set logUtil {}
        set abeClientInformation {}
        set pageContext {}
        set request {}
        set weblisketSession {}
        set storeName {}
        set modifyingStoreFrontInterface {}
        set portion {}
    }
    method initFields_StoreFrontsRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        
        
        
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_StoreFrontsRequestHelper
        next
        my initFields_StoreFrontsRequestHelper
        my jset pageContext $pageContext
        my jset request [$pageContext getRequest]
        my jset weblisketSession [::WeblisketSession new $hashMap $pageContext]
        my jset portion [::Portion new $hashMap]
        my getFormData
    }
    
    method getFormData {args} {
        if {[llength $args] == 0} {
        my jset storeName [[my jget weblisketSession] getStoreName]
        my jset modifyingStoreFrontInterface [::StoreFront new [my jget request]]
            return
        }
        return [next {*}$args]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success "Updated Successfully"
            set hashMapData [[my jget modifyingStoreFrontInterface] toHashMap]
            [[::StoreFrontsEntityFactory::getInstance] getStoreFrontsEntityInstance] update $hashMapData
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "update()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to update storefronts table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "update()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    

    method sendStoreCreatedEmails {} {
        my variable abeClientInformation modifyingStoreFrontInterface
        set storeManagerEmailSubject [string cat "Store Manager Nofification For Store: " [$modifyingStoreFrontInterface getName]]
        set adminEmailSubject [string cat "Admin Notification For Store: " [$modifyingStoreFrontInterface getName]]
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Store Created: "
        $stringBuffer append [$modifyingStoreFrontInterface getName]
        $stringBuffer append "\n\n"
        $stringBuffer append "Click here for the Admin Interface:\n"
        $stringBuffer append [$modifyingStoreFrontInterface getCurrentHomeHostName]
        $stringBuffer append "/admin/login.jsp\n\n"
        $stringBuffer append "Goto Your Store:\n"
        $stringBuffer append [$modifyingStoreFrontInterface getCurrentHomeHostName]
        $stringBuffer append [$modifyingStoreFrontInterface getName]
        $stringBuffer append "/index.jsp"
        $stringBuffer append "\n\n"
        $stringBuffer append "UserName: "
        $stringBuffer append [[my jget weblisketSession] getUserName]
        set adminEmailTextBody [jstr $stringBuffer]
        set adminBasicEmailInfo [::AdminEmailInfo new $adminEmailSubject $adminEmailTextBody]
        set storeAdminBasicEmailInfo [::StoreEmailInfo new $modifyingStoreFrontInterface $storeManagerEmailSubject $adminEmailTextBody]
        set storeAdminEmailInfo [::EmailInfo new $storeAdminBasicEmailInfo]
        set adminEmailInfo [::EmailInfo new $adminBasicEmailInfo]
        set adminUserEmailEventHandler [[::AdminUserEmailEventHandlerSingletons::getInstance] getInstance $abeClientInformation [::UserEmailEventNameData::staticGet_STORECREATED]]
        set storeAdminUserEmailEventHandler [[::StoreAdminUserEmailEventHandlerSingletons::getInstance] getInstance [::UserEmailEventNameData::staticGet_STORECREATED] $abeClientInformation $modifyingStoreFrontInterface]
        $storeAdminUserEmailEventHandler receiveEmailInfo [::UserEmailEventNameData::staticGet_STORECREATED] $storeAdminEmailInfo
        $adminUserEmailEventHandler receiveEmailInfo [::UserEmailEventNameData::staticGet_STORECREATED] $adminEmailInfo
    }
    
    method install {args} {
        if {[llength $args] == 0} {
        my variable logUtil portion
        try {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Intall StoreFront Successfully: "
            $stringBuffer appendint [junbox [$portion getCurrent] intValue]
            $stringBuffer append " of "
            $stringBuffer appendint [junbox [$portion getTotal] intValue]
            set success [jstr $stringBuffer]
            [my jget modifyingStoreFrontInterface] install [junbox [$portion getCurrent] intValue] [junbox [$portion getTotal] intValue]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "install()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to Install storefront"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "install()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method insert {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success "Added Successfully"
            set values [[my jget modifyingStoreFrontInterface] toVector]
            [[::StoreFrontsEntityFactory::getInstance] getStoreFrontsEntityInstance] insert $values
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "insert()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to add storefront"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "insert()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success "Delete Successfully"
            [[::StoreFrontsEntityFactory::getInstance] getStoreFrontsEntityInstance] delete [my jget storeName]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "delete()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to delete storefronts table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "delete()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {admin.taghelpers.StoreFrontsRequestHelper} ::StoreFrontsRequestHelper

namespace eval ::StoreFrontsRequestHelper {
}


