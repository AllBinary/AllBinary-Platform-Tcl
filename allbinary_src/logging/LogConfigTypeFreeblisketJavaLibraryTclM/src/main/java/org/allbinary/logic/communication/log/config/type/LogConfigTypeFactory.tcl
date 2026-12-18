# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.logic.communication.log.config.type

if {[info object isa class ::LogConfigTypeFactory]} {
    oo::define ::LogConfigTypeFactory superclass ::JObject
} else {
oo::class create ::LogConfigTypeFactory {
    superclass ::JObject
}
}

oo::define ::LogConfigTypeFactory {
    method initDefaults_LogConfigTypeFactory {} {
        my variable NO_DESCRIPTION AUTHENTICATION AUTHENTICATIONERROR CATEGORY CATEGORYERROR CRYPT CRYPTERROR EMAILLOGGING EMAILLOGGINGERROR ENTITYFACTORYERROR NETBEANS_MODULE NETBEANS_MODULE_ERROR FACTORYERROR FILE FILEERROR HTTP HTTPERROR HTTPREQUEST HTTPREQUESTERROR IDLOGGING JSPEXTRAOUTPUT JSPTAGEXTRAOUTPUT JSPTAG JSPTAGERROR LICENSING LICENSINGERROR LOADER LOADERERROR OS OSERROR PAYMENT PAYMENTERROR PRELOADER PRELOADERERROR PRODUCTSEARCHLOGGING PRODUCTSEARCHLOGGINGERROR SERVLET SERVLETERROR SHIPPINGERROR SQLLOGGINGERROR SQLLOGGING SQLTAGS SQLTAGSERROR STYLE STYLEERROR TAGHELPER TAGHELPERERROR TAGHELPERFACTORY TAGHELPERFACTORYERROR TAX TAXERROR VALIDATION VALIDATIONERROR VIEW VIEWERROR VIEWFACTORYERROR WORKFLOW WORKFLOWERROR XMLLOGGING XMLLOGGINGERROR XSLLOGGING XSLLOGGINGERROR REPLACE REPLACE_INFO REPLACEERROR SQLLOGGINGPOOL SQLLOGGINGPOOLERROR STATICPAGEGENERATIONLOGGING STATICPAGEGENERATIONLOGGINGERROR
        set NO_DESCRIPTION {}
        set AUTHENTICATION {}
        set AUTHENTICATIONERROR {}
        set CATEGORY {}
        set CATEGORYERROR {}
        set CRYPT {}
        set CRYPTERROR {}
        set EMAILLOGGING {}
        set EMAILLOGGINGERROR {}
        set ENTITYFACTORYERROR {}
        set NETBEANS_MODULE {}
        set NETBEANS_MODULE_ERROR {}
        set FACTORYERROR {}
        set FILE {}
        set FILEERROR {}
        set HTTP {}
        set HTTPERROR {}
        set HTTPREQUEST {}
        set HTTPREQUESTERROR {}
        set IDLOGGING {}
        set JSPEXTRAOUTPUT {}
        set JSPTAGEXTRAOUTPUT {}
        set JSPTAG {}
        set JSPTAGERROR {}
        set LICENSING {}
        set LICENSINGERROR {}
        set LOADER {}
        set LOADERERROR {}
        set OS {}
        set OSERROR {}
        set PAYMENT {}
        set PAYMENTERROR {}
        set PRELOADER {}
        set PRELOADERERROR {}
        set PRODUCTSEARCHLOGGING {}
        set PRODUCTSEARCHLOGGINGERROR {}
        set SERVLET {}
        set SERVLETERROR {}
        set SHIPPINGERROR {}
        set SQLLOGGINGERROR {}
        set SQLLOGGING {}
        set SQLTAGS {}
        set SQLTAGSERROR {}
        set STYLE {}
        set STYLEERROR {}
        set TAGHELPER {}
        set TAGHELPERERROR {}
        set TAGHELPERFACTORY {}
        set TAGHELPERFACTORYERROR {}
        set TAX {}
        set TAXERROR {}
        set VALIDATION {}
        set VALIDATIONERROR {}
        set VIEW {}
        set VIEWERROR {}
        set VIEWFACTORYERROR {}
        set WORKFLOW {}
        set WORKFLOWERROR {}
        set XMLLOGGING {}
        set XMLLOGGINGERROR {}
        set XSLLOGGING {}
        set XSLLOGGINGERROR {}
        set REPLACE {}
        set REPLACE_INFO {}
        set REPLACEERROR {}
        set SQLLOGGINGPOOL {}
        set SQLLOGGINGPOOLERROR {}
        set STATICPAGEGENERATIONLOGGING {}
        set STATICPAGEGENERATIONLOGGINGERROR {}
    }
    method initFields_LogConfigTypeFactory {} {
        my jset NO_DESCRIPTION "No Description"
        my jset AUTHENTICATION [::LogConfigType new "Authentication" [my jget NO_DESCRIPTION]]
        my jset AUTHENTICATIONERROR [::LogConfigType new "Authentication Error" [my jget NO_DESCRIPTION]]
        my jset CATEGORY [::LogConfigType new "Category" [my jget NO_DESCRIPTION]]
        my jset CATEGORYERROR [::LogConfigType new "Category Error" [my jget NO_DESCRIPTION]]
        my jset CRYPT [::LogConfigType new "Crypt" [my jget NO_DESCRIPTION]]
        my jset CRYPTERROR [::LogConfigType new "Crypt Error" [my jget NO_DESCRIPTION]]
        my jset EMAILLOGGING [::LogConfigType new "Email" [my jget NO_DESCRIPTION]]
        my jset EMAILLOGGINGERROR [::LogConfigType new "Email Error" [my jget NO_DESCRIPTION]]
        my jset ENTITYFACTORYERROR [::LogConfigType new "Entity Factory Error" [my jget NO_DESCRIPTION]]
        my jset NETBEANS_MODULE [::LogConfigType new "NetBeans Module" [my jget NO_DESCRIPTION]]
        my jset NETBEANS_MODULE_ERROR [::LogConfigType new "NetBeans Module Error" [my jget NO_DESCRIPTION]]
        my jset FACTORYERROR [::LogConfigType new "General Factory Error" [my jget NO_DESCRIPTION]]
        my jset FILE [::LogConfigType new "File" [my jget NO_DESCRIPTION]]
        my jset FILEERROR [::LogConfigType new "File Error" [my jget NO_DESCRIPTION]]
        my jset HTTP [::LogConfigType new "HTTP" [my jget NO_DESCRIPTION]]
        my jset HTTPERROR [::LogConfigType new "HTTP Error" [my jget NO_DESCRIPTION]]
        my jset HTTPREQUEST [::LogConfigType new "Http Request" [my jget NO_DESCRIPTION]]
        my jset HTTPREQUESTERROR [::LogConfigType new "Http Request Error" [my jget NO_DESCRIPTION]]
        my jset IDLOGGING [::LogConfigType new "ID Logging" [my jget NO_DESCRIPTION]]
        my jset JSPEXTRAOUTPUT [::LogConfigType new "JSP Extra Output" [my jget NO_DESCRIPTION]]
        my jset JSPTAGEXTRAOUTPUT [::LogConfigType new "JSP Tag Extra Output" [my jget NO_DESCRIPTION]]
        my jset JSPTAG [::LogConfigType new "JSP Tag" [my jget NO_DESCRIPTION]]
        my jset JSPTAGERROR [::LogConfigType new "JSP Tag Error" [my jget NO_DESCRIPTION]]
        my jset LICENSING [::LogConfigType new "Licensing" [my jget NO_DESCRIPTION]]
        my jset LICENSINGERROR [::LogConfigType new "Licensing Error" [my jget NO_DESCRIPTION]]
        my jset LOADER [::LogConfigType new "Loader" [my jget NO_DESCRIPTION]]
        my jset LOADERERROR [::LogConfigType new "Loader Error" [my jget NO_DESCRIPTION]]
        my jset OS [::LogConfigType new "OS" [my jget NO_DESCRIPTION]]
        my jset OSERROR [::LogConfigType new "OS Error" [my jget NO_DESCRIPTION]]
        my jset PAYMENT [::LogConfigType new "Payment" [my jget NO_DESCRIPTION]]
        my jset PAYMENTERROR [::LogConfigType new "Payment Error" [my jget NO_DESCRIPTION]]
        my jset PRELOADER [::LogConfigType new "PreLoader" [my jget NO_DESCRIPTION]]
        my jset PRELOADERERROR [::LogConfigType new "PreLoader Error" [my jget NO_DESCRIPTION]]
        my jset PRODUCTSEARCHLOGGING [::LogConfigType new "Product Search Logging" [my jget NO_DESCRIPTION]]
        my jset PRODUCTSEARCHLOGGINGERROR [::LogConfigType new "Product Search Logging Error" [my jget NO_DESCRIPTION]]
        my jset SERVLET [::LogConfigType new "Servlet" [my jget NO_DESCRIPTION]]
        my jset SERVLETERROR [::LogConfigType new "Servlet Error" [my jget NO_DESCRIPTION]]
        my jset SHIPPINGERROR [::LogConfigType new "Shipping Error" [my jget NO_DESCRIPTION]]
        my jset SQLLOGGINGERROR [::LogConfigType new "SQL Error" [my jget NO_DESCRIPTION]]
        my jset SQLLOGGING [::LogConfigType new "SQL Logging" [my jget NO_DESCRIPTION]]
        my jset SQLTAGS [::LogConfigType new "SQL Tag Logging" [my jget NO_DESCRIPTION]]
        my jset SQLTAGSERROR [::LogConfigType new "SQL Tag Error" [my jget NO_DESCRIPTION]]
        my jset STYLE [::LogConfigType new "Style" [my jget NO_DESCRIPTION]]
        my jset STYLEERROR [::LogConfigType new "Style Error" [my jget NO_DESCRIPTION]]
        my jset TAGHELPER [::LogConfigType new "Tag Helper" [my jget NO_DESCRIPTION]]
        my jset TAGHELPERERROR [::LogConfigType new "Tag Helper Error" [my jget NO_DESCRIPTION]]
        my jset TAGHELPERFACTORY [::LogConfigType new "Tag Helper Factory" [my jget NO_DESCRIPTION]]
        my jset TAGHELPERFACTORYERROR [::LogConfigType new "Tag Helper Factory Error" [my jget NO_DESCRIPTION]]
        my jset TAX [::LogConfigType new "Tax" [my jget NO_DESCRIPTION]]
        my jset TAXERROR [::LogConfigType new "Tax Error" [my jget NO_DESCRIPTION]]
        my jset VALIDATION [::LogConfigType new "Validation" [my jget NO_DESCRIPTION]]
        my jset VALIDATIONERROR [::LogConfigType new "Validation Error" [my jget NO_DESCRIPTION]]
        my jset VIEW [::LogConfigType new "View" [my jget NO_DESCRIPTION]]
        my jset VIEWERROR [::LogConfigType new "View Error" [my jget NO_DESCRIPTION]]
        my jset VIEWFACTORYERROR [::LogConfigType new "View Factory Error" [my jget NO_DESCRIPTION]]
        my jset WORKFLOW [::LogConfigType new "Workflow" [my jget NO_DESCRIPTION]]
        my jset WORKFLOWERROR [::LogConfigType new "Workflow Error" [my jget NO_DESCRIPTION]]
        my jset XMLLOGGING [::LogConfigType new "XML Logging" [my jget NO_DESCRIPTION]]
        my jset XMLLOGGINGERROR [::LogConfigType new "XML Logging Error" [my jget NO_DESCRIPTION]]
        my jset XSLLOGGING [::LogConfigType new "XSL Logging" [my jget NO_DESCRIPTION]]
        my jset XSLLOGGINGERROR [::LogConfigType new "XSL Logging Error" [my jget NO_DESCRIPTION]]
        my jset REPLACE [::LogConfigType new "Replace" [my jget NO_DESCRIPTION]]
        my jset REPLACE_INFO [::LogConfigType new "Replace Info" [my jget NO_DESCRIPTION]]
        my jset REPLACEERROR [::LogConfigType new "Replace Error" [my jget NO_DESCRIPTION]]
        my jset SQLLOGGINGPOOL [::LogConfigType new "SQL Pool" [my jget NO_DESCRIPTION]]
        my jset SQLLOGGINGPOOLERROR [::LogConfigType new "SQL Pool Error" [my jget NO_DESCRIPTION]]
        my jset STATICPAGEGENERATIONLOGGING [::LogConfigType new "Static Page Generation Logging" [my jget NO_DESCRIPTION]]
        my jset STATICPAGEGENERATIONLOGGINGERROR [::LogConfigType new "Static Page Generation Logging Error" [my jget NO_DESCRIPTION]]
        return
    }
    
    
    constructor {} {
        my initDefaults_LogConfigTypeFactory
        next
        my initFields_LogConfigTypeFactory
        ::PreLogUtil::put "FreeBlisket" [self] [[::CommonStrings::getInstance] jget CONSTRUCTOR]
    }
}
jregisterclass {org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory} ::LogConfigTypeFactory

namespace eval ::LogConfigTypeFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LogConfigTypeFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::LogConfigTypeFactory::staticGet_instance]
    }
}


