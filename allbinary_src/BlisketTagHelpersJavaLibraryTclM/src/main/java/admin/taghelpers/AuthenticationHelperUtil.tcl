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
# package admin.taghelpers

if {[info object isa class ::AuthenticationHelperUtil]} {
    oo::define ::AuthenticationHelperUtil superclass ::JObject
} else {
oo::class create ::AuthenticationHelperUtil {
    superclass ::JObject
}
}

oo::define ::AuthenticationHelperUtil {
    method initDefaults_AuthenticationHelperUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_AuthenticationHelperUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_AuthenticationHelperUtil
        next
        my initFields_AuthenticationHelperUtil
    }
    
    

    method isAuthorized {authenticationHelper filePath} {
        my variable logUtil
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
            $logUtil putF [string cat [[::CommonLabels::getInstance] jget START] $filePath] [self] "isAuthorized()"
        }
        set endIndex [[::HttpRequestUtil::getInstance] getLastSeparatorIndex $filePath]
        set fullPath [::AbPath new [string cat [::URLGLOBALS::getWebappPath] [jsubstring $filePath 0 $endIndex]] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        set downloadFilePermissions [::HttpFilePermissions new $fullPath]
        set userRoles [$downloadFilePermissions getUserRoles]
        set userRole [$authenticationHelper getRole]
        set basicUserRole [$userRole getBasicUserRole]
        if {[$userRoles contains $basicUserRole]} {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "Authorized" [self] "isAuthorized()"
            }
            return true
        } else {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "Not Authorized: " [jstr $basicUserRole]] [self] "isAuthorized()"
            }
            return false
        }
    }
}
jregisterclass {admin.taghelpers.AuthenticationHelperUtil} ::AuthenticationHelperUtil

namespace eval ::AuthenticationHelperUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AuthenticationHelperUtil new]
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
        return [::AuthenticationHelperUtil::staticGet_instance]
    }
}


