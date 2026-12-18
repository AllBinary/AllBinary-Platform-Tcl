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

if {[info object isa class ::AbeNoLicense]} {
    oo::define ::AbeNoLicense superclass ::JObject
} else {
oo::class create ::AbeNoLicense {
    superclass ::JObject
}
}

oo::define ::AbeNoLicense {
    method initDefaults_AbeNoLicense {} {
        my variable serverVector
        set serverVector {}
    }
    method initFields_AbeNoLicense {} {
        my jset serverVector [::BasicArrayListD new]
        return
    }
    
    constructor {} {
        my initDefaults_AbeNoLicense
        next
        my initFields_AbeNoLicense
    }
    
    

    method hasKey {} {
        return false
    }
    

    method getKey {keyName} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
    

    method getLicenseId {} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
    

    method getSpecial {} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
    

    method getServers {} {
        return [my jget serverVector]
    }
    

    method isValid {} {
        return false
    }
    

    method getLicenseType {} {
        return [[::LicenseTypeFactory::getInstance] jget UNKNOWN]
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.AbeNoLicense} ::AbeNoLicense {::AbeLicenseInterface}

namespace eval ::AbeNoLicense {
    variable abeNoLicenseValue {}
    variable abeNoLicenseSet 0
    proc staticGet_abeNoLicense {} {
        variable abeNoLicenseValue
        variable abeNoLicenseSet
        if {!$abeNoLicenseSet} {
            set abeNoLicenseSet 1
            set abeNoLicenseValue [::AbeNoLicense new]
        }
        return $abeNoLicenseValue
    }
    proc staticSet_abeNoLicense {value} {
        variable abeNoLicenseValue
        variable abeNoLicenseSet
        set abeNoLicenseSet 1
        set abeNoLicenseValue $value
    }
    proc getInstance {} {
        return [::AbeNoLicense::staticGet_abeNoLicense]
    }
}


