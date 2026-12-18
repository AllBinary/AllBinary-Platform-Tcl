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

if {[info object isa class ::HttpFilePermissions]} {
    oo::define ::HttpFilePermissions superclass ::JObject
} else {
oo::class create ::HttpFilePermissions {
    superclass ::JObject
}
}

oo::define ::HttpFilePermissions {
    method initDefaults_HttpFilePermissions {} {
        my variable logUtil commonStrings file userRoles
        set logUtil {}
        set commonStrings {}
        set file {}
        set userRoles {}
    }
    method initFields_HttpFilePermissions {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        my jset userRoles [::BasicArrayListD new]
        return
    }
    
    constructor {fullPath} {
        my initDefaults_HttpFilePermissions
        next
        my initFields_HttpFilePermissions
        my jset file [::AbFile::createAbFileFromAbPath [::AbPath new [$fullPath toFileSystemString] [[::FileUploadData::getInstance] jget FILE]]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
            [my jget logUtil] putF [string cat "Loading Privileges: " [$fullPath toFileSystemString]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        if {[my isFile]} {
            [my jget userRoles] add [[::BasicUserRoleFactory::getInstance] jget ADMINISTRATOR]
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
            [my jget logUtil] putF [string cat "User Roles: " [jstr [my jget userRoles]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    

    method isFile {} {
        return [[my jget file] isFile]
    }
    

    method getUserRoles {} {
        return [my jget userRoles]
    }
}
jregisterclass {org.allbinary.logic.communication.http.file.upload.HttpFilePermissions} ::HttpFilePermissions

namespace eval ::HttpFilePermissions {
}


