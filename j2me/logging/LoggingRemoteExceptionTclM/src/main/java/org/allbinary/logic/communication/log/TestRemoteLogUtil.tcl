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
# package org.allbinary.logic.communication.log

if {[info object isa class ::TestRemoteLogUtil]} {
    oo::define ::TestRemoteLogUtil superclass ::JObject
} else {
oo::class create ::TestRemoteLogUtil {
    superclass ::JObject
}
}

oo::define ::TestRemoteLogUtil {
    method initDefaults_TestRemoteLogUtil {} {
    }
    method initFields_TestRemoteLogUtil {} {
        return
    }
    
    constructor {} {
        next
        [::Globals::getInstance] init [::ClassLoader::getSystemClassLoader] [::TestRemoteLogUtil::staticGet_PATH]
        set logUtil [::LogUtil::getInstance]
        set commonStrings [::CommonStrings::getInstance]
        $logUtil put [$commonStrings jget EXCEPTION] "Test" "TestClass" [jexception Exception "Pretend Exception"]
    }
    
}
jregisterclass {org.allbinary.logic.communication.log.TestRemoteLogUtil} ::TestRemoteLogUtil

namespace eval ::TestRemoteLogUtil {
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
        ::TestRemoteLogUtil new
    }
}


