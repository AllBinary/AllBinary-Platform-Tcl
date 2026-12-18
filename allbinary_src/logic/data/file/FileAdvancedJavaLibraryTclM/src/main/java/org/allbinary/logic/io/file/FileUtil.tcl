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
# package org.allbinary.logic.io.file

#data/init/views/TestStore/template/type/genericTemplateObjectConfig.xml
if {[info object isa class ::FileUtil]} {
    oo::define ::FileUtil superclass ::JObject
} else {
oo::class create ::FileUtil {
    superclass ::JObject
}
}

oo::define ::FileUtil {
    method initDefaults_FileUtil {} {
        my variable logUtil directory logConfigTypeFactory commonStrings streamUtil WRITE_LABEL DATA_LABEL WRITE_METHOD
        set logUtil {}
        set directory {}
        set logConfigTypeFactory {}
        set commonStrings {}
        set streamUtil {}
        set WRITE_LABEL {}
        set DATA_LABEL {}
        set WRITE_METHOD {}
    }
    method initFields_FileUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset directory [::Directory::getInstance]
        my jset logConfigTypeFactory [::LogConfigTypeFactory::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset streamUtil [::StreamUtil::getInstance]
        my jset WRITE_LABEL "Write file: "
        my jset DATA_LABEL " data: "
        my jset WRITE_METHOD "write"
        return
    }
    
    
    constructor {} {
        my initDefaults_FileUtil
        next
        my initFields_FileUtil
    }
    
    method write {args} {
        if {[llength $args] == 2 && [joverload $args {InputStream AbFile}]} {
            lassign $args inputStream file
        set dataOutputStream [[::DataOutputStreamFactory::getInstance] getInstanceForAbFile $file]
        my write $inputStream $dataOutputStream
            return
        }
        if {[llength $args] == 2 && [joverload $args {InputStream AbDataOutputStream}]} {
            lassign $args inputStream dataOutputStream
        try {
            set dataOutputStream [[::StreamUtil::getInstance] get $inputStream $dataOutputStream [jarray 16384 0 {BYTE}]]
            $dataOutputStream flush
        } finally {
            [::StreamUtil::getInstance] close $dataOutputStream
        }
            return
        }
        if {[llength $args] == 3} {
            lassign $args inputStream dataOutputStream buffer
        try {
            set dataOutputStream [[::StreamUtil::getInstance] get $inputStream $dataOutputStream $buffer]
            $dataOutputStream flush
        } finally {
            [::StreamUtil::getInstance] close $dataOutputStream
        }
            return
        }
        if {[llength $args] == 2 && [joverload $args {String String}]} {
            lassign $args filePath string
        set dataOutputStream {}
        try {
            ::PreLogUtil::put [jstr [[[[[::StringMaker new] append [my jget WRITE_LABEL]] append $filePath] append [my jget DATA_LABEL]] append $string]] [self] [my jget WRITE_METHOD]
            set fileInputStreamFactory [::FileStreamFactory::getInstance]
            set fileOutputStream [$fileInputStreamFactory getFileOutputStreamInstance [[::StringUtil::getInstance] jget EMPTY_STRING] $filePath]
            set dataOutputStream [::AbDataOutputStream new $fileOutputStream]
            $dataOutputStream write [jgetbytes $string] 0 [string length $string]
            $dataOutputStream flush
        } finally {
            [::StreamUtil::getInstance] close $dataOutputStream
        }
            return
        }
        return [next {*}$args]
    }
    
    
    
    method copy {args} {
        if {[llength $args] == 2 && [joverload $args {AbFileInputStream AbDataOutputStream}]} {
            lassign $args dataInputStream dataOutputStream
        try {
            set dataOutputStream [[::StreamUtil::getInstance] get $dataInputStream $dataOutputStream [jarray 16384 0 {BYTE}]]
            $dataOutputStream flush
        } finally {
            [::StreamUtil::getInstance] close $dataOutputStream
            [::StreamUtil::getInstance] close $dataInputStream
        }
            return
        }
        if {[llength $args] == 2 && [joverload $args {AbPath AbPath}]} {
            lassign $args fromAbPath to
        my variable logUtil logConfigTypeFactory
        set COPY "copy"
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Copying AbPaths from: "
                $stringBuffer append [jstr $fromAbPath]
                $stringBuffer append " to: "
                $stringBuffer append [jstr $to]
                $logUtil putF [jstr $stringBuffer] [::FileUtil::getInstance] $COPY
            }
            if {[expr {$fromAbPath eq {}}]} {
                ::error [jexception Exception "Cannot Copy From A Null Location"]
            }
            if {[expr {$to eq {}}]} {
                ::error [jexception Exception "Cannot Copy To A Null Location"]
            }
            set fromLocationFile [::AbFile::createAbFileFromAbPath $fromAbPath]
            set toLocationFile [::AbFile::createAbFileFromAbPath $to]
            if {[$fromLocationFile isFile]} {
                if {[$toLocationFile isDirectory]} {
                    set file [::AbFile::createAbFileWithChild $toLocationFile [$fromLocationFile getName]]
                    my copyFile $fromLocationFile $file
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                        set stringBuffer [::StringMaker new]
                        $stringBuffer append "Copied file="
                        $stringBuffer append [$fromLocationFile getName]
                        $stringBuffer append " from: "
                        $stringBuffer append [$fromLocationFile getPath]
                        $stringBuffer append " to: "
                        $stringBuffer append [$toLocationFile getPath]
                        $logUtil putF [jstr $stringBuffer] [::FileUtil::getInstance] $COPY
                    }
                } else {
                    my copyFile $fromLocationFile $toLocationFile
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                        set stringBuffer [::StringMaker new]
                        $stringBuffer append "Copied file with new name "
                        $stringBuffer append " from: "
                        $stringBuffer append [$fromLocationFile getPath]
                        $stringBuffer append " to: "
                        $stringBuffer append [$toLocationFile getPath]
                        $logUtil putF [jstr $stringBuffer] [::FileUtil::getInstance] $COPY
                    }
                }
            } elseif {[expr {[$fromLocationFile isDirectory] && [$toLocationFile isDirectory]}]} {
                if {[expr {[[$fromAbPath toFileSystemString] charAt [jint [expr {[[$fromAbPath toFileSystemString] length] - 1}]]] == [::File::staticGet_separatorChar]}]} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                        $logUtil putF "Copying subdirectories" [::FileUtil::getInstance] $COPY
                    }
                    set fileArray [::FileWrapperUtil::wrapFiles [$fromLocationFile listFiles]]
                    for {set index 0} {[expr {$index < [$fileArray length]}]} {jpostincr index 1} {
                        set file [$fileArray get $index]
                        if {[$file isFile]} {
                            set aFile [::AbFile::createAbFileWithChild $toLocationFile [$file getName]]
                            my copyFile $file $aFile
                        } elseif {[$file isDirectory]} {
                            my copyDirectory $file $toLocationFile
                        } else {
                            ::error [jexception Exception "File Copy Error"]
                        }
                    }
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                        $logUtil putF "Copied subdirectories" [::FileUtil::getInstance] $COPY
                    }
                } else {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                        $logUtil putF "Copyinhg directory" [::FileUtil::getInstance] $COPY
                    }
                    my copyDirectory $fromLocationFile $toLocationFile
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                        $logUtil putF "Copied directory" [::FileUtil::getInstance] $COPY
                    }
                }
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILEERROR]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Error Copying fromAbPath: "
                $stringBuffer append [jstr $fromAbPath]
                $stringBuffer append " to: "
                $stringBuffer append [jstr $to]
                $logUtil put [jstr $stringBuffer] [::FileUtil::getInstance] $COPY $e
            }
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    

    method fixPath {file path realPath cloud} {
        set beginIndex [jint [expr {[[$file getPath] indexOf $cloud] + [string length $cloud]}]]
        set endIndex [[$file getPath] indexOf [$file getName]]
        set fixedPathString [string cat [$realPath toFileSystemString] [[$file getPath] substring $beginIndex $endIndex]]
        set fixedPath [::AbPath new $fixedPathString [[::StringUtil::getInstance] jget EMPTY_STRING]]
        [my jget directory] create $fixedPath
        set string [$fixedPath toFileSystemString]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[my jget logConfigTypeFactory] jget FILE]]} {
            [my jget logUtil] putF $string [self] "fixPath"
        }
        set outPath [::AbPath new $string [$file getName]]
        return $outPath
    }
    
    method copyToCloud {args} {
        if {[llength $args] == 4 && [joverload $args {AbFile AbPath AbPath String}]} {
            lassign $args file path realPath cloud
        my copyToCloud $file $path $realPath $cloud false false
            return
        }
        if {[llength $args] == 6} {
            lassign $args file path realPath cloud overwriteNewer overwriteAll
        my variable logUtil logConfigTypeFactory
        try {
            set outPath [my fixPath $file $path $realPath $cloud]
            set outFile [::AbFile::createAbFileFromAbPath $outPath]
            if {[expr {![my copyPrepare $file $outFile $overwriteNewer $overwriteAll]}]} {
                return
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "Out File: "
                    $stringBuffer append [$outFile getPath]
                    $stringBuffer append " In File: "
                    $stringBuffer append [$file getPath]
                    $stringBuffer append " to cloud."
                    $logUtil putF [jstr $stringBuffer] [::FileUtil::getInstance] "copyToCloud"
                }
            }
            set dataOutputStream [[::DataOutputStreamFactory::getInstance] getInstanceForAbFile $outFile]
            set fileInputStream [::AbFileLocalInputStream new $file]
            my copy $fileInputStream $dataOutputStream
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILEERROR]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Error Copying File File: "
                $stringBuffer append [jstr $file]
                $stringBuffer append " to cloud."
                $logUtil put [jstr $stringBuffer] [::FileUtil::getInstance] "copyToCloud" $e
            }
            ::error $e
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args file outFile
        my copyToCloud $file $outFile false false
            return
        }
        if {[llength $args] == 4 && [joverload $args {AbFile AbFile BOOLEAN BOOLEAN}]} {
            lassign $args file outFile overwriteNewer overwriteAll
        my variable logUtil logConfigTypeFactory
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {![my copyPrepare $file $outFile $overwriteNewer $overwriteAll]}]} {
                return
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                    $stringBuffer delete 0 [$stringBuffer length]
                    $stringBuffer append "Out File: "
                    $stringBuffer append [$outFile getPath]
                    $stringBuffer append " In File: "
                    $stringBuffer append [$file getPath]
                    $stringBuffer append " to cloud."
                    $logUtil putF [jstr $stringBuffer] [::FileUtil::getInstance] "copyToCloud"
                }
            }
            set dataOutputStream [[::DataOutputStreamFactory::getInstance] getInstanceForAbFile $outFile]
            set fileInputStream [::AbFileLocalInputStream new $file]
            my copy $fileInputStream $dataOutputStream
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILEERROR]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Error Copying File File: "
                $stringBuffer append [jstr $file]
                $stringBuffer append " to cloud."
                $logUtil put [jstr $stringBuffer] [::FileUtil::getInstance] "copyToCloud" $e
            }
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    
    
    
    

    method copyPrepare {fromFile toFile overwriteNewer overwriteAll} {
        my variable logUtil logConfigTypeFactory
        if {[$toFile exists]} {
            set stringBuffer [::StringMaker new]
            if {$overwriteAll} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                    $stringBuffer delete 0 [$stringBuffer length]
                    $stringBuffer append "Overwriting File: "
                    $stringBuffer append [$toFile getPath]
                    $logUtil putF [jstr $stringBuffer] [::FileUtil::getInstance] "copyFile"
                }
                $toFile delete
                $toFile createNewFile
            } elseif {[expr {[expr {[$toFile lastModified] < [$fromFile lastModified]}] && $overwriteNewer}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                    $stringBuffer delete 0 [$stringBuffer length]
                    $stringBuffer append "Newer by: "
                    $stringBuffer appendlong [jlong [expr {[$fromFile lastModified] - [$toFile lastModified]}]]
                    $stringBuffer append "ms "
                    $stringBuffer append "Copying File: "
                    $stringBuffer append [$toFile getPath]
                    $logUtil putF [jstr $stringBuffer] [::FileUtil::getInstance] "copyFile"
                }
                $toFile delete
                $toFile createNewFile
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                    $stringBuffer delete 0 [$stringBuffer length]
                    $stringBuffer append "File Already Exists"
                    if {$overwriteNewer} {
                        $stringBuffer append " And Is Not Older"
                    } else {
                        $stringBuffer append " And Not A In Overwrite Mode"
                    }
                    $stringBuffer append [[::CommonLabels::getInstance] jget COLON_SEP]
                    $stringBuffer append [$toFile getPath]
                    $logUtil putF [jstr $stringBuffer] [::FileUtil::getInstance] "copyFile"
                }
                return false
            }
        } else {
            $toFile createNewFile
        }
        return true
    }
    
    method copyFile {args} {
        if {[llength $args] == 2} {
            lassign $args fromFile toFile
        my copyFile $fromFile $toFile false false
            return
        }
        if {[llength $args] == 4} {
            lassign $args fromFile toFile overwriteNewer overwriteAll
        my variable logUtil logConfigTypeFactory
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Copying "
                $stringBuffer appendlong [$fromFile length]
                $stringBuffer append " bytes from File: "
                $stringBuffer append [$fromFile getPath]
                $stringBuffer append " to: "
                $stringBuffer append [$toFile getPath]
                $logUtil putF [jstr $stringBuffer] [::FileUtil::getInstance] "copyFile"
            }
            if {[expr {![my copyPrepare $fromFile $toFile $overwriteNewer $overwriteAll]}]} {
                return
            }
            set dataOutputStream [[::DataOutputStreamFactory::getInstance] getInstanceForAbFile $toFile]
            set fileInputStream [::AbFileInputStream::createFromAbFile $fromFile]
            my copy $fileInputStream $dataOutputStream
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILEERROR]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Error Copying File fromFile: "
                $stringBuffer append [jstr $fromFile]
                $stringBuffer append " to: "
                $stringBuffer append [jstr $toFile]
                $logUtil put [jstr $stringBuffer] [::FileUtil::getInstance] "copyFile" $e
            }
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    
    
    

    method copyDirectoryPortion {fromDirectoryAbPath toDirectoryAbPath overwriteNewer overwriteAll current total} {
        set file [::AbFile::createAbFileFromAbPath $fromDirectoryAbPath]
        if {[expr {![$file isDirectory]}]} {
            ::error [jexception Exception [string cat "Not a directory: " [$file getPath]]]
        }
        set fileList [[my jget directory] search $file true]
        set size [$fileList size]
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Searched: "
        $stringBuffer append [$file getPath]
        $stringBuffer append " Total: "
        $stringBuffer appendint $size
        set portion [jint [expr {[jdiv $size $total] + 1}]]
        set start [jint [expr {$portion * $current}]]
        set end [jint [expr {$start + $portion}]]
        if {[expr {$end > $size}]} {
            set end $size
        }
        $stringBuffer append " Section: "
        $stringBuffer appendint $start
        $stringBuffer append " - "
        $stringBuffer appendint $end
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[my jget logConfigTypeFactory] jget FILE]]} {
            [my jget logUtil] putF [jstr $stringBuffer] [::FileUtil::getInstance] "copySomeFilesToDirectory()"
        }
        set nextFile {}
        for {set index $start} {[expr {$index < $end}]} {jpostincr index 1} {
            set nextFile [$fileList get $index]
            if {[$nextFile isDirectory]} {
            } else {
                set path [[::AbPath new [$nextFile getPath] [[::StringUtil::getInstance] jget EMPTY_STRING]] getPath]
                set beginIndex [[$fromDirectoryAbPath getPath] length]
                if {[expr {[jstringfind $path [::URLGLOBALS::getWebappPath] first] < 0}]} {
                    set beginIndex [jint [expr {$beginIndex - [[[::AbPath new [::URLGLOBALS::getWebappPath] [[::StringUtil::getInstance] jget EMPTY_STRING]] getPath] length]}]]
                }
                set newPath [string cat [$toDirectoryAbPath toFileSystemString] [jsubstring $path $beginIndex]]
                set toFile [::AbFile::createAbFileFromAbPath [::AbPath new $newPath [[::StringUtil::getInstance] jget EMPTY_STRING]]]
                my copyFile $nextFile $toFile $overwriteNewer $overwriteAll
            }
        }
    }
    

    method copyDirectory {fromFile to} {
        my variable logUtil logConfigTypeFactory
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Copying Directory from: "
                $stringBuffer append [$fromFile getPath]
                $stringBuffer append " to: "
                $stringBuffer append [$to getPath]
                $logUtil putF [jstr $stringBuffer] [::FileUtil::getInstance] "copyDirectory"
            }
            set newDirectory [::FileUtil::getNewDirectory $fromFile]
            set newDirectoryAbPath [::AbPath new [string cat [string cat [$to getPath] [[::AbPathData::getInstance] jget SEPARATOR]] $newDirectory] [[::StringUtil::getInstance] jget EMPTY_STRING]]
            if {[expr {![[my jget directory] create $newDirectoryAbPath]}]} {
                ::error [jexception Exception [string cat "Failed to create directory: " [jstr $newDirectoryAbPath]]]
            }
            set fileArray [::FileWrapperUtil::wrapFiles [$fromFile listFiles]]
            set size [$fileArray length]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILE]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Copying "
                $stringBuffer appendint $size
                $stringBuffer append " files from: "
                $stringBuffer append [$fromFile getPath]
                $stringBuffer append " to: "
                $stringBuffer append [$to getPath]
                $logUtil putF [jstr $stringBuffer] [::FileUtil::getInstance] "copyDirectory"
            }
            set file {}
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set file [$fileArray get $index]
                if {[$file isFile]} {
                    my copyFile $file [::AbFile::createAbFilePathAndName [jstr $newDirectoryAbPath] [$file getName]]
                } elseif {[$file isDirectory]} {
                    my copyDirectory $file [::AbFile::createAbFileFromAbPath $newDirectoryAbPath]
                } else {
                    ::error [jexception Exception "File Copy Error"]
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [$logConfigTypeFactory jget FILEERROR]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Error Copying Directory fromFile: "
                $stringBuffer append [jstr $fromFile]
                $stringBuffer append " to: "
                $stringBuffer append [jstr $to]
                $logUtil put [jstr $stringBuffer] [::FileUtil::getInstance] "copyDirectory" $e
            }
            ::error $e
        }
    }
    
    

    method shouldSkip {file skipFiles} {
        set size [$skipFiles length]
        set skipFile {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set skipFile [$skipFiles get $index]
            if {[expr {[[$file getPath] compareTo $skipFile] == 0}]} {
                return true
            }
        }
        return false
    }
    
    

    method loadFileAsList {file max byteArray1} {
        return [[::FileUtil2::getInstance] loadFileAsList $file $max $byteArray1]
    }
}
jregisterclass {org.allbinary.logic.io.file.FileUtil} ::FileUtil

namespace eval ::FileUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::FileUtil new]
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
        return [::FileUtil::staticGet_instance]
    }
    proc getNewDirectory {fromFile} {
        set newDirectory [$fromFile getPath]
        set separatorChar [[::FilePathData::getInstance] jget PATH_START]
        if {[[::AbIOSystem::getInstance] isType "com.vobject.appengine.java.io"]} {
            set separatorChar [[::AbPathData::getInstance] jget SEPARATOR]
        }
        set lastIndex [jstringfind $newDirectory $separatorChar last]
        if {[expr {$lastIndex >= [string length $newDirectory]}]} {
            set newDirectory [jsubstring $newDirectory 0 [jint [expr {[string length $newDirectory] - 1}]]]
            set lastIndex [jstringfind $newDirectory $separatorChar last]
        }
        return [jsubstring $newDirectory $lastIndex [string length $newDirectory]]
    }
}


