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

if {[info object isa class ::LicenseClientAndServerTest]} {
    oo::define ::LicenseClientAndServerTest superclass ::JObject
} else {
oo::class create ::LicenseClientAndServerTest {
    superclass ::JObject
}
}

oo::define ::LicenseClientAndServerTest {
    method initDefaults_LicenseClientAndServerTest {} {
        my variable logUtil vector
        set logUtil {}
        set vector {}
    }
    method initFields_LicenseClientAndServerTest {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset vector [::BasicArrayListD new]
        return
    }
    
    constructor {options} {
        my initDefaults_LicenseClientAndServerTest
        next
        my initFields_LicenseClientAndServerTest
        [::LicenseInitInfoUtil::getInstance] setFilePath [string cat [::PrintLicenseInitInfo::staticGet_PATH] [[::PATH_GLOBALS::getInstance] jget INIT_PATH]]
        for {set index 1} {[expr {$index < [$options length]}]} {jpostincr index 1} {
            [my jget vector] add [$options get $index]
        }
        if {[expr {[$options length] < 2}]} {
            set file [::File new [string cat [::PrintLicenseInitInfo::staticGet_PATH] "testlicenseservers.txt"]]
            set reader [::FileReader new $file]
            set lineNumberReader [::LineNumberReader new $reader]
            while {[$lineNumberReader ready]} {
                [my jget vector] add [$lineNumberReader readLine]
            }
        }
    }
    

    method test {} {
        my variable logUtil vector
        set stringBuffer [::StringMaker new]
        try {
            set list [::BasicArrayListD new]
            set TESTING "Testing with new licence:<br/>"
            set PROCESSING "Processing: <br/>"
            set END "<br/>End<br/>"
            set RESULT "Test Result: "
            set size [$vector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                $stringBuffer append $TESTING
                set serverName [$vector get $index]
                try {
                    set licenseInitInfo [::LicenseInitInfo new]
                    $licenseInitInfo addServer $serverName
                    [::LicenseInitInfoUtil::getInstance] write $licenseInitInfo
                    set abeClientInformation [::AbeClientInformationInterfaceFactory::getInstance]
                    set xmlRpcAbeLicenseClient [::XmlRpcAbeLicenseRetrievalClient new $abeClientInformation]
                    set abeLicenseInterface [$xmlRpcAbeLicenseClient get {}]
                    if {[expr {$abeLicenseInterface ne {}}]} {
                        $stringBuffer append $PROCESSING
                        $stringBuffer append [jstr $abeLicenseInterface]
                    }
                    $stringBuffer append $END
                    $logUtil putF [string cat $RESULT [jstr $stringBuffer]] [self] "test"
                    $stringBuffer delete 0 [$stringBuffer length]
                } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                    $list add $serverName
                    $logUtil put [string cat "Test Error: " [jstr $stringBuffer]] [self] "test" $e
                }
            }
            $logUtil putF [string cat [string cat [string cat "Total Servers Failed: " [jstr [$list size]]] " Failed Servers: "] [jstr $list]] [self] "test"
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [string cat "Test Error: " [jstr $stringBuffer]] [self] "test" $e
        }
    }
    
}
jregisterclass {org.allbinary.logic.system.security.licensing.LicenseClientAndServerTest} ::LicenseClientAndServerTest

namespace eval ::LicenseClientAndServerTest {
    proc main {args} {
        try {
            set licensingTest [::LicenseClientAndServerTest new $args]
            $licensingTest test
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set logUtil [::LogUtil::getInstance]
            $logUtil put [[::CommonStrings::getInstance] jget EXCEPTION] "main()" "main()" $e
        }
    }
}


