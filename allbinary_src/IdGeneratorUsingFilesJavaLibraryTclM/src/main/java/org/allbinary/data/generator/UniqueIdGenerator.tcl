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
        my variable logUtil newFile id
        set logUtil {}
        set newFile {}
        set id 0
    }
    method initFields_UniqueIdGenerator {} {
        my jset logUtil [::LogUtil::getInstance]
        
        my jset id 0
        return
    }
    
    constructor {} {
        my initDefaults_UniqueIdGenerator
        next
        my initFields_UniqueIdGenerator
    }
    

    method initialize {value} {
        my variable newFile
        try {
            $newFile createNewFile
            set idData [[::DataOutputStreamFactory::getInstance] getInstanceForAbFile $newFile]
            $idData writeLong $value
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget IDLOGGING]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "initialize" $e
            }
        }
    }
    

    method setFile {filePathName name} {
        my jset newFile [::AbFile::createAbFile $filePathName]
    }
    

    method getNext {} {
        my variable newFile id
        set idData {}
        set idOutData {}
        try {
            set idFile [::AbFileInputStream::createFromAbFile $newFile]
            set idData [::AbDataInputStream new $idFile]
            my jset id [$idData readLong]
            set idOutFile [::AbFileOutputStream::createFromAbFile $newFile]
            set idOutData [::AbDataOutputStream new $idOutFile]
            $idOutData writeLong [jlong [expr {$id + 1}]]
            set idLong $id
            return [jstr $idLong]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget IDLOGGING]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "getNext" $e
            }
            return "Error"
        } finally {
            [::StreamUtil::getInstance] close $idData
            [::StreamUtil::getInstance] close $idOutData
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


