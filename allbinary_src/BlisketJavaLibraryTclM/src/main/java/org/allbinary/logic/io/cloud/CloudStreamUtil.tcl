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
# package org.allbinary.logic.io

if {[info object isa class ::CloudStreamUtil]} {
    oo::define ::CloudStreamUtil superclass ::JObject
} else {
oo::class create ::CloudStreamUtil {
    superclass ::JObject
}
}

oo::define ::CloudStreamUtil {
    method initDefaults_CloudStreamUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_CloudStreamUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_CloudStreamUtil
        next
        my initFields_CloudStreamUtil
    }
    
    

    method getFile {file} {
        set inputStream [::AbFileInputStream::createFromAbFile $file]
        set available [$inputStream available]
        if {[expr {$available > 0}]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                [my jget logUtil] putF [string cat "Cloud File Bytes: " [jstr $available]] [self] "processRequest()"
            }
        }
        return $inputStream
    }
    

    method getFileAnyWhere {file} {
        my variable logUtil
        set inputStream [::AbFileLocalInputStream new $file]
        set available [$inputStream available]
        if {[expr {$available > 0}]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "Local File Bytes: " [jstr $available]] [self] "processRequest()"
            }
        } else {
            set inputStream [::AbFileInputStream::createFromAbFile $file]
            set available [$inputStream available]
            if {[expr {$available > 0}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                    $logUtil putF [string cat "Cloud File Bytes: " [jstr $available]] [self] "processRequest()"
                }
            }
        }
        return $inputStream
    }
    

    method getFileLocal {file} {
        set inputStream [::AbFileLocalInputStream new $file]
        set available [$inputStream available]
        if {[expr {$available > 0}]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                [my jget logUtil] putF [string cat "Local File Bytes: " [jstr $available]] [self] "processRequest()"
            }
        }
        return $inputStream
    }
}
jregisterclass {org.allbinary.logic.io.CloudStreamUtil} ::CloudStreamUtil

namespace eval ::CloudStreamUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::CloudStreamUtil new]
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
        return [::CloudStreamUtil::staticGet_instance]
    }
}


