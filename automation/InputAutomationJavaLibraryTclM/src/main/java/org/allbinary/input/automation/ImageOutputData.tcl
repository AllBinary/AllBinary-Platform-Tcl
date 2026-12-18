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
# package org.allbinary.input.automation

if {[info object isa class ::ImageOutputData]} {
    oo::define ::ImageOutputData superclass ::JObject
} else {
oo::class create ::ImageOutputData {
    superclass ::JObject
}
}

oo::define ::ImageOutputData {
    method initDefaults_ImageOutputData {} {
    }
    method initFields_ImageOutputData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.ImageOutputData} ::ImageOutputData

namespace eval ::ImageOutputData {
    variable SAVE_PATHValue {}
    variable SAVE_PATHSet 0
    proc staticGet_SAVE_PATH {} {
        variable SAVE_PATHValue
        variable SAVE_PATHSet
        if {!$SAVE_PATHSet} {
            set SAVE_PATHSet 1
            set SAVE_PATHValue [jstr [[[[[::StringMaker new] append [::System::getProperty "user.dir"]] appendchar [[::FilePathData::getInstance] jget SEPARATORCHAR]] append "saves"] appendchar [[::FilePathData::getInstance] jget SEPARATORCHAR]]]
        }
        return $SAVE_PATHValue
    }
    proc staticSet_SAVE_PATH {value} {
        variable SAVE_PATHValue
        variable SAVE_PATHSet
        set SAVE_PATHSet 1
        set SAVE_PATHValue $value
    }
}


