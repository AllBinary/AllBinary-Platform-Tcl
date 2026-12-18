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
# package org.allbinary.data.generator

if {[info object isa class ::UniqueIdGenerator]} {
    oo::define ::UniqueIdGenerator superclass ::JObject
} else {
oo::class create ::UniqueIdGenerator {
    superclass ::JObject
}
}

oo::define ::UniqueIdGenerator {
    method initDefaults_UniqueIdGenerator {} {
        my variable logUtil idGeneratorEntity name
        set logUtil {}
        set idGeneratorEntity {}
        set name {}
    }
    method initFields_UniqueIdGenerator {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_UniqueIdGenerator
        next
        my initFields_UniqueIdGenerator
        my jset idGeneratorEntity [::IdGeneratorEntityFactory::getInstance]
    }
    

    method initialize {value} {
        try {
            set vector [::BasicArrayListD new]
            $vector add [my jget name]
            $vector add [jstr [jstr $value]]
            [my jget idGeneratorEntity] insert $vector
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget IDLOGGING]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "initialize" $e
            }
        }
    }
    

    method setFile {filePathName name} {
        my jset name $name
    }
    

    method getNext {} {
        my variable idGeneratorEntity name
        try {
            set idLong [$idGeneratorEntity get $name]
            set newValue [jstr [jlong [expr {[junbox $idLong longValue] + 1}]]]
            $idGeneratorEntity update $name $newValue
            return [jstr $idLong]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget IDLOGGING]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "getNext" $e
            }
            return "Error"
        }
    }
}
jregisterclass {org.allbinary.data.generator.UniqueIdGenerator} ::UniqueIdGenerator {::IdGeneratorInterface}

namespace eval ::UniqueIdGenerator {
    variable EXTValue {}
    variable EXTSet 0
    proc staticGet_EXT {} {
        variable EXTValue
        variable EXTSet
        if {!$EXTSet} {
            set EXTSet 1
            set EXTValue ".unq"
        }
        return $EXTValue
    }
    proc staticSet_EXT {value} {
        variable EXTValue
        variable EXTSet
        set EXTSet 1
        set EXTValue $value
    }
}


