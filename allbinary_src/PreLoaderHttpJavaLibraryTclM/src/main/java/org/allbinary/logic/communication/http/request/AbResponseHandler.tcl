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
# package org.allbinary.logic.communication.http.request

if {[info object isa class ::AbResponseHandler]} {
    oo::define ::AbResponseHandler superclass ::JObject
} else {
oo::class create ::AbResponseHandler {
    superclass ::JObject
}
}

oo::define ::AbResponseHandler {
    method initDefaults_AbResponseHandler {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_AbResponseHandler {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_AbResponseHandler
        next
        my initFields_AbResponseHandler
    }
    
    
    
    
    
}
jregisterclass {org.allbinary.logic.communication.http.request.AbResponseHandler} ::AbResponseHandler

namespace eval ::AbResponseHandler {
    proc sendJspTagRedirect {pageContext e} {
        set logUtil [::LogUtil::getInstance]
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGERROR]]} {
                $logUtil put "Jsp Tag Exception" "AbResponseHandler" "sendJspRedirect()" $e
            }
            ::AbResponseHandler::sendRedirect $pageContext [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget ERRORPAGE]
        } on error {e2 jcatchOptions} {
            set e2 [jcaughtThrowable $e2 $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget LICENSINGERROR]]} {
                $logUtil put "Exception in Redirect Handling" "AbResponseHandler" "sendJspRedirect" $e
            }
            ::error [::JspTagException new]
        }
    }
    proc sendServletRedirect {pageContext e} {
        set logUtil [::LogUtil::getInstance]
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGERROR]]} {
                $logUtil put "Jsp Tag Exception" "AbResponseHandler" "sendJspRedirect()" $e
            }
            ::AbResponseHandler::sendRedirect $pageContext [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget ERRORPAGE]
        } on error {e2 jcatchOptions} {
            set e2 [jcaughtThrowable $e2 $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget LICENSINGERROR]]} {
                $logUtil put "Exception in Redirect Handling" "AbResponseHandler" "sendJspRedirect" $e
            }
            ::error [::ServletException new]
        }
    }
    proc sendJspTagLicensingRedirect {pageContext e} {
        set logUtil [::LogUtil::getInstance]
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGERROR]]} {
                $logUtil put "Licensing Exception" "AbResponseHandler" "sendJspTagLicensingRedirect()" $e
            }
            ::AbResponseHandler::sendRedirect $pageContext [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget LICENSEERRORPAGE]
        } on error {e2 jcatchOptions} {
            set e2 [jcaughtThrowable $e2 $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget LICENSINGERROR]]} {
                $logUtil put "Exception in Redirect Handling" "AbResponseHandler" "sendJspTagLicensingRedirect" $e
            }
            ::error [::JspTagException new]
        }
    }
    proc sendServletLicensingRedirect {pageContext e} {
        set logUtil [::LogUtil::getInstance]
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget JSPTAGERROR]]} {
                $logUtil put "Licensing Exception" "AbResponseHandler" "sendServletLicensingRedirect()" $e
            }
            ::AbResponseHandler::sendRedirect $pageContext [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget LICENSEERRORPAGE]
        } on error {e2 jcatchOptions} {
            set e2 [jcaughtThrowable $e2 $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget LICENSINGERROR]]} {
                $logUtil put "Exception in Redirect Handling" "AbResponseHandler" "sendServletLicensingRedirect" $e
            }
            ::error [::ServletException new]
        }
    }
    proc sendRedirect {pageContext page} {
        set request [$pageContext getRequest]
        set response [$pageContext getResponse]
        set requestDispatcher [$request getRequestDispatcher $page]
        if {[$response isCommitted]} {
            $response sendRedirect $page
        } else {
            try {
                $requestDispatcher forward $request $response
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                [$pageContext getOut] print [string cat "Error: " $page]
            }
        }
    }
}


