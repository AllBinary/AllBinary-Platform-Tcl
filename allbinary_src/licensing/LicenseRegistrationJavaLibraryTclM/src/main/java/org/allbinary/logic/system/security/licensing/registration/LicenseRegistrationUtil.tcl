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
# package org.allbinary.logic.system.security.licensing.registration

if {[info object isa class ::LicenseRegistrationUtil]} {
    oo::define ::LicenseRegistrationUtil superclass ::JObject
} else {
oo::class create ::LicenseRegistrationUtil {
    superclass ::JObject
}
}

oo::define ::LicenseRegistrationUtil {
    method initDefaults_LicenseRegistrationUtil {} {
    }
    method initFields_LicenseRegistrationUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.system.security.licensing.registration.LicenseRegistrationUtil} ::LicenseRegistrationUtil

namespace eval ::LicenseRegistrationUtil {
    proc process {abeClientInformation registrationId} {
        try {
            set commonStrings [::CommonStrings::getInstance]
            ::PreLogUtil::put [string cat [[::CommonLabels::getInstance] jget START_LABEL] "License Registration"] "LicenseRegistrationUtil" [$commonStrings jget PROCESS]
            set registrationConfiguration [::RegistrationConfiguration::getInstance]
            $registrationConfiguration setRegistrationCode $registrationId
            $registrationConfiguration write
            set hashtable [$abeClientInformation toHashtable]
            $hashtable put [[::RegistrationConfiguration::getInstance] jget NAME] $registrationId
            $hashtable put "message" [[::SpecialMessageUtil::getInstance] get]
            [::XmlRpcRemoteLicenseRegistrationClient new $abeClientInformation] get $hashtable
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE "License Registration Exception" "LicenseRegistrationUtil" "License Registration" $e
        }
    }
}


