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

if {[info object isa class ::HttpFilePermissionsUtil]} {
    oo::define ::HttpFilePermissionsUtil superclass ::JObject
} else {
oo::class create ::HttpFilePermissionsUtil {
    superclass ::JObject
}
}

oo::define ::HttpFilePermissionsUtil {
    method initDefaults_HttpFilePermissionsUtil {} {
    }
    method initFields_HttpFilePermissionsUtil {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method create {path} {
        set file [::AbFile::createAbFileFromAbPath $path]
        if {[expr {![$file isFile]}]} {
            $file createNewFile
        }
    }
}
jregisterclass {org.allbinary.logic.communication.http.file.upload.HttpFilePermissionsUtil} ::HttpFilePermissionsUtil

namespace eval ::HttpFilePermissionsUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::HttpFilePermissionsUtil new]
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
        return [::HttpFilePermissionsUtil::staticGet_instance]
    }
}


