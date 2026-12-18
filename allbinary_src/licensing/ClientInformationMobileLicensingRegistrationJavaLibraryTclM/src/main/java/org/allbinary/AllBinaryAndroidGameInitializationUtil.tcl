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
# package org.allbinary

if {[info object isa class ::AllBinaryAndroidGameInitializationUtil]} {
    oo::define ::AllBinaryAndroidGameInitializationUtil superclass ::JObject
} else {
oo::class create ::AllBinaryAndroidGameInitializationUtil {
    superclass ::JObject
}
}

oo::define ::AllBinaryAndroidGameInitializationUtil {
    method initDefaults_AllBinaryAndroidGameInitializationUtil {} {
    }
    method initFields_AllBinaryAndroidGameInitializationUtil {} {
        return
    }

    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.AllBinaryAndroidGameInitializationUtil} ::AllBinaryAndroidGameInitializationUtil

namespace eval ::AllBinaryAndroidGameInitializationUtil {
    proc init {} {
        set resourceUtil [::ResourceUtil::getInstance]
        set androidResources [::AndroidResources::getInstance]
        set licenseInitInfoUtil [::LicenseInitInfoUtil::getInstance]
        $resourceUtil addResource [$licenseInitInfoUtil jget INITFILENAME] [jstr [[$androidResources jget raw] jget licenseinitdata]]
        $resourceUtil addResource [[::PartnerIdentifierFileUtil::getInstance] jget FILE_NAME] [jstr [[$androidResources jget raw] jget partner]]
        $resourceUtil addResource [$licenseInitInfoUtil jget ABOUT] [jstr [[$androidResources jget raw] jget about]]
    }
}


