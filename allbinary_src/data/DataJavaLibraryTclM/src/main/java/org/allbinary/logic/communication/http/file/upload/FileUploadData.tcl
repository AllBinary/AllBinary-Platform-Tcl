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
# package org.allbinary.logic.communication.http.file.upload

if {[info object isa class ::FileUploadData]} {
    oo::define ::FileUploadData superclass ::JObject
} else {
oo::class create ::FileUploadData {
    superclass ::JObject
}
}

oo::define ::FileUploadData {
    method initDefaults_FileUploadData {} {
        my variable FILE UPLOAD_TO_FILE_PATH FILE_DATA
        set FILE {}
        set UPLOAD_TO_FILE_PATH {}
        set FILE_DATA {}
    }
    method initFields_FileUploadData {} {
        my jset FILE "download_file_permissions.xml"
        my jset UPLOAD_TO_FILE_PATH "FILE_UPLOAD_UPLOAD_TO_FILE_PATH"
        my jset FILE_DATA "FILE_UPLOAD_FILE_DATA"
        return
    }

    constructor {} {
        my initDefaults_FileUploadData
        next
        my initFields_FileUploadData
    }
    
}
jregisterclass {org.allbinary.logic.communication.http.file.upload.FileUploadData} ::FileUploadData

namespace eval ::FileUploadData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::FileUploadData new]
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
        return [::FileUploadData::staticGet_instance]
    }
}


