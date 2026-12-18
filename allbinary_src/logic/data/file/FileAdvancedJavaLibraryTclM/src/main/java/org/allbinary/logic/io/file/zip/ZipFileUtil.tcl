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
# package org.allbinary.logic.io.file.zip

if {[info object isa class ::ZipFileUtil]} {
    oo::define ::ZipFileUtil superclass ::JObject
} else {
oo::class create ::ZipFileUtil {
    superclass ::JObject
}
}

oo::define ::ZipFileUtil {
    method initDefaults_ZipFileUtil {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_ZipFileUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_ZipFileUtil
        next
        my initFields_ZipFileUtil
    }
    
    

    method create {outFilename fileBasicArrayList} {
        my variable logUtil
        try {
            set zipFile [::AbFile::createAbFile $outFilename]
            if {[$zipFile exists]} {
                $zipFile delete
            }
            $zipFile createNewFile
            set outputStream [::ZipOutputStream new [::AbFileOutputStream::createFromAbFile $zipFile]]
            set streamUtil [::StreamUtil::getInstance]
            set stringBuffer [::StringMaker new]
            set byteArray [jarray 16384 0 {BYTE}]
            set fileInputStream {}
            set size [$fileBasicArrayList size]
            set current 0
            for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
                set file [$fileBasicArrayList get $i]
                if {[$file isDirectory]} {
                } elseif {[$file isFile]} {
                    $stringBuffer delete 0 [$stringBuffer length]
                    $stringBuffer appendint $current
                    $stringBuffer append " Creating Zip File Entry: "
                    $stringBuffer append [$file getPath]
                    $logUtil putF [jstr $stringBuffer] [self] "create()"
                    try {
                        set fileInputStream [::AbFileInputStream::createFromAbFile $file]
                        $outputStream putNextEntry [::ZipEntry new [$file getPath]]
                        $streamUtil get $fileInputStream $outputStream $byteArray
                        $outputStream closeEntry
                        $streamUtil close $fileInputStream
                    } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                        $logUtil putF [string cat "Skipping File (Probably Local): " [$file getPath]] [self] "create()"
                    }
                }
                jpostincr current 1
            }
            $streamUtil close $outputStream
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "create" $e
        }
    }
    

    method unzip {path zipFile fileName} {
        set buffer [jarray 16384 0 {BYTE}]
        set inputStream {}
        try {
            set inputStream [::ZipInputStream new [::AbFileInputStream::createFromAbFile $zipFile]]
            set zipEntry {}
            set stringBuffer [::StringMaker new]
            set fileUtil [::FileUtil::getInstance]
            while {[expr {[set zipEntry [$inputStream getNextEntry]] ne {}}]} {
                set entryName [$zipEntry getName]
                if {[$zipEntry isDirectory]} {
                } else {
                    set entryFile [::AbFile::createAbFile [string cat $path $entryName]]
                    $stringBuffer delete 0 [$stringBuffer length]
                    $stringBuffer append "ZipEntry Name: "
                    $stringBuffer append $entryName
                    $stringBuffer append " isFile: "
                    $stringBuffer appendboolean [$entryFile isFile]
                    $stringBuffer append " isDirectory: "
                    $stringBuffer appendboolean [$entryFile isDirectory]
                    $stringBuffer append " getParent: "
                    $stringBuffer append [$entryFile getParent]
                    [my jget logUtil] putF [jstr $stringBuffer] [self] "unzip"
                    set dataOutputStream [[::DataOutputStreamFactory::getInstance] getInstanceForAbFile $entryFile]
                    $fileUtil write $inputStream $dataOutputStream $buffer
                }
                $inputStream closeEntry
            }
        } finally {
            [::StreamUtil::getInstance] close $inputStream
        }
    }
}
jregisterclass {org.allbinary.logic.io.file.zip.ZipFileUtil} ::ZipFileUtil

namespace eval ::ZipFileUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ZipFileUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::ZipFileUtil::staticGet_instance]
    }
}


