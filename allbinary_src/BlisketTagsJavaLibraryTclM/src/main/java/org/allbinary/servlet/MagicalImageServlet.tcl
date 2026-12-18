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
# package org.allbinary.servlet
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpServlet}

if {[info object isa class ::MagicalImageServlet]} {
    oo::define ::MagicalImageServlet superclass ::HttpServlet
} else {
oo::class create ::MagicalImageServlet {
    superclass ::HttpServlet
}
}

oo::define ::MagicalImageServlet {
    method initDefaults_MagicalImageServlet {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_MagicalImageServlet {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_MagicalImageServlet
        next
        my initFields_MagicalImageServlet
    }
    

    method processRequest {request response} {
        set inputStream {}
        try {
            [::BlisketServletUtil::getInstance] init $request
            set requestURI [$request getRequestURI]
            set file [::AbFile::createAbFile [string cat [::URLGLOBALS::getWebappPath] $requestURI]]
            set inputStream [[::CloudStreamUtil::getInstance] getFileAnyWhere $file]
            set outputStream [::ByteArrayOutputStream new 8000]
            set byteArray [[::StreamUtil::getInstance] getByteArray $inputStream $outputStream [jarray 16384 0 {BYTE}]]
            $response setContentType "image/jpeg;charset=utf-8"
            [$response getOutputStream] write $byteArray
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "processRequest()" $e
            }
        } finally {
            [::StreamUtil::getInstance] close [$response getOutputStream]
            if {[expr {![[::StreamUtil::getInstance] close $inputStream]}]} {
                $response sendError [::HttpServletResponse::staticGet_SC_NOT_FOUND]
            }
        }
    }
    

    method doGet {request response} {
        my processRequest $request $response
    }
    

    method doPost {request response} {
        my processRequest $request $response
    }
    

    method getServletInfo {} {
        return "Serves Up Image From Local or Cloud"
    }
}
jregisterclass {org.allbinary.servlet.MagicalImageServlet} ::MagicalImageServlet

namespace eval ::MagicalImageServlet {
}


