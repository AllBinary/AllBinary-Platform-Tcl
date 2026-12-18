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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbContext}

if {[info object isa class ::StaticPagesRequestHelper]} {
    oo::define ::StaticPagesRequestHelper superclass ::AbContext
} else {
oo::class create ::StaticPagesRequestHelper {
    superclass ::AbContext
}
}

oo::define ::StaticPagesRequestHelper {
    method initDefaults_StaticPagesRequestHelper {} {
        my variable logUtil abeClientInformation request storeName searchParams xslFile
        set logUtil {}
        set abeClientInformation {}
        set request {}
        set storeName {}
        set searchParams {}
        set xslFile {}
    }
    method initFields_StaticPagesRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        
        
        
        
        return
    }
    
    constructor {propertiesHashMap pageContext} {
        my initDefaults_StaticPagesRequestHelper
        next $propertiesHashMap $pageContext
        my initFields_StaticPagesRequestHelper
        my jset request [$pageContext getRequest]
        my jset xslFile [$propertiesHashMap get [[::TransformInfoData::getInstance] jget TEMPLATEFILENAME]]
        my getFormData
    }
    
    method getFormData {args} {
        if {[llength $args] == 0} {
        my variable request
        my jset storeName [$request getParameter [[::StoreFrontData::getInstance] jget NAME]]
        my jset searchParams [::SearchParams new $request]
            return
        }
        return [next {*}$args]
    }
    

    method email {} {
        my variable logUtil abeClientInformation storeName
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
                $logUtil putF "Generated Static Pages Notification Email" [self] "email"
            }
            set storeFrontInterface [::StoreFrontFactory::getInstance $storeName]
            set adminEmailSubject "Generated Static Pages Email Notification"
            set adminEmailTextBody [string cat "Generated static pages for store: " $storeName]
            set adminBasicEmailInfo [::AdminEmailInfo new $adminEmailSubject $adminEmailTextBody]
            set storeAdminBasicEmailInfo [::StoreEmailInfo new $storeFrontInterface $adminEmailSubject $adminEmailTextBody]
            set storeAdminEmailInfo [::EmailInfo new $storeAdminBasicEmailInfo]
            set adminEmailInfo [::EmailInfo new $adminBasicEmailInfo]
            set adminUserEmailEventHandler [[::AdminUserEmailEventHandlerSingletons::getInstance] getInstance $abeClientInformation [::UserEmailEventNameData::staticGet_STOREGENERATINGSTATICPAGES]]
            set storeAdminUserEmailEventHandler [[::StoreAdminUserEmailEventHandlerSingletons::getInstance] getInstance [::UserEmailEventNameData::staticGet_STOREGENERATINGSTATICPAGES] $abeClientInformation $storeFrontInterface]
            $storeAdminUserEmailEventHandler receiveEmailInfo [::UserEmailEventNameData::staticGet_STOREGENERATINGSTATICPAGES] $storeAdminEmailInfo
            $adminUserEmailEventHandler receiveEmailInfo [::UserEmailEventNameData::staticGet_STOREGENERATINGSTATICPAGES] $adminEmailInfo
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGINGERROR]]} {
                $logUtil put [[my jget commonStrings] jget FAILURE] [self] "email" $e
            }
        }
    }
    

    method generateStaticPages {} {
        my variable logUtil
        try {
            set contentType [[::AcceptableResponseGenerator::getInstance] get [my jget request]]
            set searchRequest [::SearchRequest new {} [my jget searchParams] [my jget xslFile] $contentType [my getPropertiesHashMap] [my getPageContext]]
            set success [[::ProductListingFactory::getInstance $searchRequest] generateAll [my jget storeName]]
            my email
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "generateStaticPages()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to generate staticpages table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "generateStaticPages()" $e
            }
            return $error
        }
    }
    

    method makePublic {} {
        my variable logUtil
        try {
            set storeFrontInterface [::StoreFrontFactory::getInstance [my jget storeName]]
            set fromAbPath [::AbPath new [string cat [$storeFrontInterface getTestHtmlPath] [$storeFrontInterface getStaticPath]] [[::StringUtil::getInstance] jget EMPTY_STRING]]
            set toAbPath [::AbPath new [string cat [string cat [string cat [::URLGLOBALS::getWebappPath] [$storeFrontInterface getName]] [[::AbPathData::getInstance] jget SEPARATOR]] [$storeFrontInterface getStaticPath]] [[::StringUtil::getInstance] jget EMPTY_STRING]]
            [::FileUtil::getInstance] copy $fromAbPath $toAbPath
            set success "Made Public"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "makePublic()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to makePublic"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "makePublic()" $e
            }
            return $error
        }
    }
}
jregisterclass {admin.taghelpers.StaticPagesRequestHelper} ::StaticPagesRequestHelper {::TagHelperInterface}

namespace eval ::StaticPagesRequestHelper {
}


