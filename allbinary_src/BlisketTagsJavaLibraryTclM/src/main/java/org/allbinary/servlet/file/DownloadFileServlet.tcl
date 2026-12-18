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
# package org.allbinary.servlet.file
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpServlet}

if {[info object isa class ::DownloadFileServlet]} {
    oo::define ::DownloadFileServlet superclass ::HttpServlet
} else {
oo::class create ::DownloadFileServlet {
    superclass ::HttpServlet
}
}

oo::define ::DownloadFileServlet {
    method initDefaults_DownloadFileServlet {} {
        my variable logUtil commonStrings DOWNLOAD DEFAULT_BUFFER_SIZE
        set logUtil {}
        set commonStrings {}
        set DOWNLOAD {}
        set DEFAULT_BUFFER_SIZE 0
    }
    method initFields_DownloadFileServlet {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset DOWNLOAD "download"
        my jset DEFAULT_BUFFER_SIZE 16384
        return
    }

    constructor {} {
        my initDefaults_DownloadFileServlet
        next
        my initFields_DownloadFileServlet
    }
    

    method processRequest {request response} {
        my variable DOWNLOAD
        set inputStream {}
        try {
            [::BlisketServletUtil::getInstance] init $request
            set requestPath [$request getRequestURI]
            if {[expr {$requestPath eq {}}]} {
                $response sendError [::HttpServletResponse::staticGet_SC_NOT_FOUND]
                return
            }
            set beginIndex [jstringfind $requestPath $DOWNLOAD first]
            set filePath [[::StringUtil::getInstance] jget EMPTY_STRING]
            if {[expr {$beginIndex >= 0}]} {
                set filePath [jsubstring $requestPath [jint [expr {$beginIndex + [string length $DOWNLOAD]}]]]
            } else {
                $response sendError [::HttpServletResponse::staticGet_SC_NOT_FOUND]
            }
            set file [::AbFile::createAbFile [string cat [::URLGLOBALS::getWebappPath] $filePath]]
            if {[expr {![$file exists]}]} {
                $response sendError [::HttpServletResponse::staticGet_SC_NOT_FOUND]
                return
            }
            set hashMap [[::StdUtil::getInstance] createHashMap]
            set authenticationHelper [[::AuthenticationHelperFactory new] getInstance $hashMap $request]
            if {[$authenticationHelper isAuthenticated]} {
                if {[[::AuthenticationHelperUtil::getInstance] isAuthorized $authenticationHelper $filePath]} {
                    set inputStream [[::CloudStreamUtil::getInstance] getFile $file]
                    set contentType [[my getServletContext] getMimeType [$file getName]]
                    if {[expr {$contentType eq {}}]} {
                        set contentType "application/octet-stream"
                    }
                    $response reset
                    $response setBufferSize [my jget DEFAULT_BUFFER_SIZE]
                    $response setContentType $contentType
                    $response setHeader "Content-Length" [jstr [$file length]]
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "attachment; filename=\""
                    $stringBuffer append [$file getName]
                    $stringBuffer append [[::CommonSeps::getInstance] jget QUOTE]
                    $response setHeader "Content-Disposition" [jstr $stringBuffer]
                    [::StreamUtil::getInstance] get $inputStream [$response getOutputStream] [jarray 16348 0 {BYTE}]
                } else {
                    $response sendError [::HttpServletResponse::staticGet_SC_UNAUTHORIZED] "You are not Authorized"
                }
            } else {
                $response sendError [::HttpServletResponse::staticGet_SC_UNAUTHORIZED] "Please Login"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "processRequest()" $e
            }
            $response sendError [::HttpServletResponse::staticGet_SC_NOT_FOUND]
        } finally {
            [::StreamUtil::getInstance] close [$response getOutputStream]
            if {[expr {![[::StreamUtil::getInstance] close $inputStream]}]} {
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
        return "Serves Up Cloud Files"
    }
}
jregisterclass {org.allbinary.servlet.file.DownloadFileServlet} ::DownloadFileServlet

namespace eval ::DownloadFileServlet {
}


