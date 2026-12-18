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
# package servlet.request
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpServlet}

if {[info object isa class ::RequestHandler]} {
    oo::define ::RequestHandler superclass ::HttpServlet
} else {
oo::class create ::RequestHandler {
    superclass ::HttpServlet
}
}

oo::define ::RequestHandler {
    method initDefaults_RequestHandler {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_RequestHandler {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_RequestHandler
        next
        my initFields_RequestHandler
    }
    
    method init {args} {
        if {[llength $args] == 1} {
            lassign $args config
        my [jsupermethod [self class] init] $config
            return
        }
        return [next {*}$args]
    }
    

    method destroy {} {
    }
    

    method processRequest {request response} {
        my variable logUtil
        try {
            $response setContentType "text/html"
            set out [$response getWriter]
            set workflowInterface [::RequestWorkFlowFactory::getInstance $request $response [my getServletConfig] [my getServletContext]]
            if {[expr {$workflowInterface ne {}}]} {
                $out print [$workflowInterface process]
            }
            $out flush
            $out close
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SERVLETERROR]]} {
                $logUtil put "Servlet LicensingException" [self] "processRequest()" $e
            }
            $response sendRedirect [[[[my jget abcs] jget globals] jget URLGLOBALS] jget LICENSEERRORPAGE]
        }
    }
    

    method doGet {request response} {
        my processRequest $request $response
    }
    

    method doPost {request response} {
        my processRequest $request $response
    }
    

    method getServletInfo {} {
        return "WorkFlow Request Handler"
    }
}
jregisterclass {servlet.request.RequestHandler} ::RequestHandler

namespace eval ::RequestHandler {
}


