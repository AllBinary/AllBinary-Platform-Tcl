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

if {[info object isa class ::PrintLicenseInitInfo]} {
    oo::define ::PrintLicenseInitInfo superclass ::JObject
} else {
oo::class create ::PrintLicenseInitInfo {
    superclass ::JObject
}
}

oo::define ::PrintLicenseInitInfo {
    method initDefaults_PrintLicenseInitInfo {} {
    }
    method initFields_PrintLicenseInitInfo {} {
        return
    }
    
    constructor {options} {
        next
        [::LicenseInitInfoUtil::getInstance] setFilePath [string cat [::PrintLicenseInitInfo::staticGet_PATH] [[::PATH_GLOBALS::getInstance] jget INIT_PATH]]
    }
    

    method getLicenseInitInfo {} {
        set licenseInitInfoUtil [::LicenseInitInfoUtil::getInstance]
        if {[[::FileFactory::getInstance] isFile [$licenseInitInfoUtil getFilePath]]} {
            return [$licenseInitInfoUtil read]
        } else {
            puts [jstr [string cat "No Licence File at: " [$licenseInitInfoUtil getFilePath]]]
            return [::LicenseInitInfo new]
        }
    }
    

    method printInitInfo {} {
        try {
            set licenseInitInfo [my getLicenseInitInfo]
            puts [jstr [string cat "License ID: " [$licenseInitInfo getLicenseId]]]
            set list [$licenseInitInfo getServerList]
            set size [$list size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                puts [jstr [string cat "Lic Serv: " [jstr [$list get $index]]]]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            puts [jstr [string cat "Error: " [jstr $e]]]
            $e printStackTrace
        }
    }
    
}
jregisterclass {org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo} ::PrintLicenseInitInfo

namespace eval ::PrintLicenseInitInfo {
    variable PATHValue {}
    variable PATHSet 0
    proc staticGet_PATH {} {
        variable PATHValue
        variable PATHSet
        if {!$PATHSet} {
            set PATHSet 1
            set PATHValue "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"
        }
        return $PATHValue
    }
    proc staticSet_PATH {value} {
        variable PATHValue
        variable PATHSet
        set PATHSet 1
        set PATHValue $value
    }
    proc main {args} {
        set initInfo [::PrintLicenseInitInfo new $args]
        $initInfo printInitInfo
    }
}


