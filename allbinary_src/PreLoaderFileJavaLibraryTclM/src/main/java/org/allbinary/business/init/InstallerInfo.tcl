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
# package org.allbinary.business.init

if {[info object isa class ::InstallerInfo]} {
    oo::define ::InstallerInfo superclass ::JObject
} else {
oo::class create ::InstallerInfo {
    superclass ::JObject
}
}

oo::define ::InstallerInfo {
    method initDefaults_InstallerInfo {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_InstallerInfo {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_InstallerInfo
        next
        my initFields_InstallerInfo
    }
    

    method write {} {
        set FILEABPATH [::AbPath new [string cat [::URLGLOBALS::getMainPath] [::InstallerInfo::staticGet_PACKAGE]] [::InstallerInfo::staticGet_INITFILENAME]]
        try {
            set newFile [::AbFile::createAbFileFromAbPath $FILEABPATH]
            $newFile createNewFile
            set dataOutputStream [[::DataOutputStreamFactory::getInstance] getInstanceForAbFile $newFile]
            set cryptedUserName [[[::WeakCrypt new 1] encrypt [my getUserName]] getBytes]
            set cryptedPassword [[[::WeakCrypt new 2] encrypt [my getPassword]] getBytes]
            $dataOutputStream writeUTF [::DatabaseEncoder::encode $cryptedUserName]
            $dataOutputStream writeUTF [::DatabaseEncoder::encode $cryptedPassword]
            ::InstallerInfo::staticSet_hasRead false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                [my jget logUtil] putF "Failed" [self] "write"
            }
            ::error $e
        }
    }
    

    method read {} {
        my variable logUtil
        set FILEABPATH [::AbPath new [string cat [::URLGLOBALS::getMainPath] [::InstallerInfo::staticGet_PACKAGE]] [::InstallerInfo::staticGet_INITFILENAME]]
        try {
            set file [::AbFile::createAbFileFromAbPath $FILEABPATH]
            if {[$file isFile]} {
                set iFile [::AbFileLocalInputStream new $file]
                set iData [::AbDataInputStream new $iFile]
                set decryptedUserName [jstringfrom [::DatabaseEncoder::decode [$iData readUTF]]]
                set decryptedPassword [jstringfrom [::DatabaseEncoder::decode [$iData readUTF]]]
                my setUserName [[::WeakCrypt new 1] decrypt $decryptedUserName]
                my setPassword [[::WeakCrypt new 2] decrypt $decryptedPassword]
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADER]]} {
                    $logUtil putF [string cat "Not a File - Failed Loading: " [jstr $FILEABPATH]] [self] "read"
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                $logUtil putF "Failed" [self] "read"
            }
        }
    }
    
    

    method setUserName {userName} {
        ::InstallerInfo::staticSet_userName $userName
    }
    

    method setPassword {password} {
        ::InstallerInfo::staticSet_password $password
    }
    

    method updateIfNeeded {} {
        if {[expr {![::InstallerInfo::staticGet_hasRead]}]} {
            ::InstallerInfo::staticSet_hasRead true
            my read
            if {[expr {[expr {[::InstallerInfo::staticGet_userName] eq {}}] || [expr {[::InstallerInfo::staticGet_password] eq {}}]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADER]]} {
                    [my jget logUtil] putF "Failed" [self] "updateIfNeeded"
                }
            }
        }
    }
    

    method getUserName {} {
        my updateIfNeeded
        return [::InstallerInfo::staticGet_userName]
    }
    

    method getPassword {} {
        my updateIfNeeded
        return [::InstallerInfo::staticGet_password]
    }
    

    method isValid {userName password} {
        my updateIfNeeded
        if {[expr {[expr {[expr {[expr {[::InstallerInfo::staticGet_userName] ne {}}] && [expr {[jcompareto [::InstallerInfo::staticGet_userName] $userName] == 0}]}] && [expr {[::InstallerInfo::staticGet_password] ne {}}]}] && [expr {[jcompareto [::InstallerInfo::staticGet_password] $password] == 0}]}]} {
            return true
        }
        return false
    }
}
jregisterclass {org.allbinary.business.init.InstallerInfo} ::InstallerInfo

namespace eval ::InstallerInfo {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InstallerInfo new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    variable INITFILENAMEValue {}
    variable INITFILENAMESet 0
    proc staticGet_INITFILENAME {} {
        variable INITFILENAMEValue
        variable INITFILENAMESet
        if {!$INITFILENAMESet} {
            set INITFILENAMESet 1
            set INITFILENAMEValue "installerdata.dat"
        }
        return $INITFILENAMEValue
    }
    proc staticSet_INITFILENAME {value} {
        variable INITFILENAMEValue
        variable INITFILENAMESet
        set INITFILENAMESet 1
        set INITFILENAMEValue $value
    }
    variable PACKAGEValue {}
    variable PACKAGESet 0
    proc staticGet_PACKAGE {} {
        variable PACKAGEValue
        variable PACKAGESet
        if {!$PACKAGESet} {
            set PACKAGESet 1
            set PACKAGEValue [[::PATH_GLOBALS::getInstance] jget INIT_PATH]
        }
        return $PACKAGEValue
    }
    proc staticSet_PACKAGE {value} {
        variable PACKAGEValue
        variable PACKAGESet
        set PACKAGESet 1
        set PACKAGEValue $value
    }
    variable userNameValue {}
    variable userNameSet 0
    proc staticGet_userName {} {
        variable userNameValue
        variable userNameSet
        if {!$userNameSet} {
            set userNameSet 1
            set userNameValue [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
        return $userNameValue
    }
    proc staticSet_userName {value} {
        variable userNameValue
        variable userNameSet
        set userNameSet 1
        set userNameValue $value
    }
    variable passwordValue {}
    variable passwordSet 0
    proc staticGet_password {} {
        variable passwordValue
        variable passwordSet
        if {!$passwordSet} {
            set passwordSet 1
            set passwordValue [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
        return $passwordValue
    }
    proc staticSet_password {value} {
        variable passwordValue
        variable passwordSet
        set passwordSet 1
        set passwordValue $value
    }
    variable hasReadValue {}
    variable hasReadSet 0
    proc staticGet_hasRead {} {
        variable hasReadValue
        variable hasReadSet
        if {!$hasReadSet} {
            set hasReadSet 1
            set hasReadValue false
        }
        return $hasReadValue
    }
    proc staticSet_hasRead {value} {
        variable hasReadValue
        variable hasReadSet
        set hasReadSet 1
        set hasReadValue $value
    }
    proc setHasRead {value} {
        ::InstallerInfo::staticSet_hasRead $value
    }
}


