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

if {[info object isa class ::SetLicenseInitInfo]} {
    oo::define ::SetLicenseInitInfo superclass ::JObject
} else {
oo::class create ::SetLicenseInitInfo {
    superclass ::JObject
}
}

oo::define ::SetLicenseInitInfo {
    method initDefaults_SetLicenseInitInfo {} {
        my variable vector
        set vector {}
    }
    method initFields_SetLicenseInitInfo {} {
        my jset vector [::BasicArrayListD new]
        return
    }
    
    constructor {options} {
        my initDefaults_SetLicenseInitInfo
        next
        my initFields_SetLicenseInitInfo
        [::LicenseInitInfoUtil::getInstance] setFilePath [string cat [::PrintLicenseInitInfo::staticGet_PATH] [[::PATH_GLOBALS::getInstance] jget INIT_PATH]]
        for {set index 1} {[expr {$index < [$options length]}]} {jpostincr index 1} {
            [my jget vector] add [$options get $index]
        }
    }
    

    method getLicenseInitInfo {} {
        set licenseInitInfoUtil [::LicenseInitInfoUtil::getInstance]
        if {[[::FileFactory::getInstance] isFile [$licenseInitInfoUtil jget INITFILENAME]]} {
            return [$licenseInitInfoUtil read]
        } else {
            return [::LicenseInitInfo new]
        }
    }
    

    method createNewLicenseInitInfo {licenceServerVector} {
        try {
            if {[expr {$licenceServerVector eq {}}]} {
                ::error [jexception Exception "null BasicArrayList Passed - Just Make Empty if you want"]
            }
            set licenseInitInfo [my getLicenseInitInfo]
            puts [jstr "License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php"]
            $licenseInitInfo clearServers
            set file [::File new [string cat [::PrintLicenseInitInfo::staticGet_PATH] "licenseservers.txt"]]
            set reader [::FileReader new $file]
            set lineNumberReader [::LineNumberReader new $reader]
            while {[$lineNumberReader ready]} {
                $licenseInitInfo addServer [$lineNumberReader readLine]
            }
            [::LicenseInitInfoUtil::getInstance] write $licenseInitInfo
            [::LicenseInitInfoUtil::getInstance] read
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            puts [jstr [string cat "Error: " [jstr $e]]]
            $e printStackTrace
        }
    }
    
}
jregisterclass {org.allbinary.logic.system.security.licensing.SetLicenseInitInfo} ::SetLicenseInitInfo

namespace eval ::SetLicenseInitInfo {
    variable stdinputValue {}
    variable stdinputSet 0
    proc staticGet_stdinput {} {
        variable stdinputValue
        variable stdinputSet
        if {!$stdinputSet} {
            set stdinputSet 1
            set stdinputValue [::BufferedReader new [::InputStreamReader new [::System::staticGet_in]]]
        }
        return $stdinputValue
    }
    proc staticSet_stdinput {value} {
        variable stdinputValue
        variable stdinputSet
        set stdinputSet 1
        set stdinputValue $value
    }
    proc main {args} {
        set initInfo [::SetLicenseInitInfo new $args]
        $initInfo createNewLicenseInitInfo [::BasicArrayListD new]
    }
}


