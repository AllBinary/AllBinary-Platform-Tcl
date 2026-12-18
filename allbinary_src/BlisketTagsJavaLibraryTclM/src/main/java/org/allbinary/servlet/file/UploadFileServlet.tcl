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

if {[info object isa class ::UploadFileServlet]} {
    oo::define ::UploadFileServlet superclass ::HttpServlet
} else {
oo::class create ::UploadFileServlet {
    superclass ::HttpServlet
}
}

oo::define ::UploadFileServlet {
    method initDefaults_UploadFileServlet {} {
        my variable logUtil commonStrings requestHashMap fileName
        set logUtil {}
        set commonStrings {}
        set requestHashMap {}
        set fileName {}
    }
    method initFields_UploadFileServlet {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }

    constructor {} {
        my initDefaults_UploadFileServlet
        next
        my initFields_UploadFileServlet
    }
    

    method processRequest {request response} {
        my variable requestHashMap
        set isError false
        set inputStream {}
        try {
            [::BlisketServletUtil::getInstance] init $request
            my jset requestHashMap [[::MultipartRequestParams new $request] toHashMap]
            set filePath [$requestHashMap get [[::FileUploadData::getInstance] jget UPLOAD_TO_FILE_PATH]]
            if {[expr {$filePath eq {}}]} {
                set isError true
                $response sendError [::HttpServletResponse::staticGet_SC_NOT_FOUND]
                return
            }
            set hashMap [[::StdUtil::getInstance] createHashMap]
            set authenticationHelper [[::AuthenticationHelperFactory new] getInstance $hashMap $request]
            if {[$authenticationHelper isAuthenticated]} {
                if {[[::AuthenticationHelperUtil::getInstance] isAuthorized $authenticationHelper $filePath]} {
                    my saveFile $filePath
                    $response setContentType "text/plain"
                    [$response getOutputStream] write [jgetbytes "OK!"]
                } else {
                    set isError true
                    $response sendError [::HttpServletResponse::staticGet_SC_UNAUTHORIZED] "You are not Authorized"
                }
            } else {
                set isError true
                $response sendError [::HttpServletResponse::staticGet_SC_UNAUTHORIZED] "Please Login"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "processRequest()" $e
            }
            set isError true
            $response sendError [::HttpServletResponse::staticGet_SC_NOT_FOUND]
        } finally {
            if {[expr {!$isError}]} {
                [::StreamUtil::getInstance] close [$response getOutputStream]
            }
            if {[expr {![[::StreamUtil::getInstance] close $inputStream]}]} {
            }
        }
    }
    

    method saveFile {filePath} {
        my variable fileName
        set fileOutputStream {}
        try {
            set fileItem [[my jget requestHashMap] get [[::FileUploadData::getInstance] jget FILE_DATA]]
            if {[expr {[expr {$fileItem ne {}}] && [expr {[$fileItem getSize] > 1}]}]} {
                my jset fileName [[::HttpRequestUtil::getInstance] generateFileName [$fileItem getName]]
                if {[expr {[jendswith $filePath "/"] || [jendswith $filePath "\\"]}]} {
                    set filePath [string cat $filePath $fileName]
                }
                set file [::AbFile::createAbFile [string cat [::URLGLOBALS::getWebappPath] $filePath]]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "Uploaded File: "
                    $stringBuffer append $fileName
                    $stringBuffer append " New File: "
                    $stringBuffer append [$file getPath]
                    [my jget logUtil] putF [jstr $stringBuffer] [self] "saveFile()"
                }
                ::HttpFileUploadUtil::log $fileItem
                set byteArray [$fileItem get]
                if {[$file isFile]} {
                    $file delete
                    $file createNewFile
                }
                set fileOutputStream [::AbFileOutputStream::createFromAbFile $file]
                $fileOutputStream write $byteArray
            }
        } finally {
            if {[expr {$fileOutputStream ne {}}]} {
                $fileOutputStream close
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
        return "Upload Cloud Files"
    }
}
jregisterclass {org.allbinary.servlet.file.UploadFileServlet} ::UploadFileServlet

namespace eval ::UploadFileServlet {
}


