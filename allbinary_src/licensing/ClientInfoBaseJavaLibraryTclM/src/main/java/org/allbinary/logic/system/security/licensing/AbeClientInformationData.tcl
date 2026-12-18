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
# package org.allbinary.logic.system.security.licensing

if {[info object isa class ::AbeClientInformationData]} {
    oo::define ::AbeClientInformationData superclass ::JObject
} else {
oo::class create ::AbeClientInformationData {
    superclass ::JObject
}
}

oo::define ::AbeClientInformationData {
    method initDefaults_AbeClientInformationData {} {
        my variable KEY NAME VERSION SPECIALNAME LICENSEID LICENSE_TYPE PREVIOUSLICENSEID OSNAME OSARCH OSVERSION OS HARDWARE LICENSESERVERS NEWLICENSE ISNEW SPECIAL
        set KEY {}
        set NAME {}
        set VERSION {}
        set SPECIALNAME {}
        set LICENSEID {}
        set LICENSE_TYPE {}
        set PREVIOUSLICENSEID {}
        set OSNAME {}
        set OSARCH {}
        set OSVERSION {}
        set OS {}
        set HARDWARE {}
        set LICENSESERVERS {}
        set NEWLICENSE {}
        set ISNEW {}
        set SPECIAL {}
    }
    method initFields_AbeClientInformationData {} {
        my jset KEY "KEY"
        my jset NAME "NAME"
        my jset VERSION "VERSION"
        my jset SPECIALNAME "SPECIALNAME"
        my jset LICENSEID "LICENSEID"
        my jset LICENSE_TYPE "LICENSETYPE"
        my jset PREVIOUSLICENSEID "PREVIOUSLICENSEID"
        my jset OSNAME "OSNAME"
        my jset OSARCH "OSARCH"
        my jset OSVERSION "OSVERSION"
        my jset OS "OS"
        my jset HARDWARE "HARDWARE"
        my jset LICENSESERVERS "LICENSESERVERS"
        my jset NEWLICENSE "NEWLICENSE"
        my jset ISNEW "ISNEW"
        my jset SPECIAL "SPECIAL"
        return
    }
    
    
    constructor {} {
        my initDefaults_AbeClientInformationData
        next
        my initFields_AbeClientInformationData
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.AbeClientInformationData} ::AbeClientInformationData

namespace eval ::AbeClientInformationData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AbeClientInformationData new]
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
        return [::AbeClientInformationData::staticGet_instance]
    }
}


