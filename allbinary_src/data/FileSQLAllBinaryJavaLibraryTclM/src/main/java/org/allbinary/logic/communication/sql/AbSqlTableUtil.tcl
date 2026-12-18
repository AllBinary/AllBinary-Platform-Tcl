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
# package org.allbinary.logic.communication.sql

if {[info object isa class ::AbSqlTableUtil]} {
    oo::define ::AbSqlTableUtil superclass ::JObject
} else {
oo::class create ::AbSqlTableUtil {
    superclass ::JObject
}
}

oo::define ::AbSqlTableUtil {
    method initDefaults_AbSqlTableUtil {} {
        my variable logUtil EXTENSION END SAVING_BACKUP_PATH FILE_LABEL METHOD_RESTORE_TABLE METHOD_BACKUP_TABLE METHOD_BACKUP_FILE METHOD_GET_OUTPUT_STREAM TABLE_CREATION_SUCCESS DROPPED_SUCCESS SAVING APPENDING TABLE_LABEL BACKUP_SUCCESS ERROR_CREATING TOTAL_LABEL SECTION_LABEL DASH PORTION_RESTORED specialCharArray NEW_LINE stringUtil commonStrings commonSeps sqlStrings
        set logUtil {}
        set EXTENSION {}
        set END {}
        set SAVING_BACKUP_PATH {}
        set FILE_LABEL {}
        set METHOD_RESTORE_TABLE {}
        set METHOD_BACKUP_TABLE {}
        set METHOD_BACKUP_FILE {}
        set METHOD_GET_OUTPUT_STREAM {}
        set TABLE_CREATION_SUCCESS {}
        set DROPPED_SUCCESS {}
        set SAVING {}
        set APPENDING {}
        set TABLE_LABEL {}
        set BACKUP_SUCCESS {}
        set ERROR_CREATING {}
        set TOTAL_LABEL {}
        set SECTION_LABEL {}
        set DASH {}
        set PORTION_RESTORED {}
        set specialCharArray {}
        set NEW_LINE {}
        set stringUtil {}
        set commonStrings {}
        set commonSeps {}
        set sqlStrings {}
    }
    method initFields_AbSqlTableUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset EXTENSION ".adb"
        my jset END "')\n"
        my jset SAVING_BACKUP_PATH "Saving Backup: Path: "
        my jset FILE_LABEL " File: "
        my jset METHOD_RESTORE_TABLE "restoreTable()"
        my jset METHOD_BACKUP_TABLE "backupTable()"
        my jset METHOD_BACKUP_FILE "backupFile()"
        my jset METHOD_GET_OUTPUT_STREAM "getOutputStream()"
        my jset TABLE_CREATION_SUCCESS "Table Creation Successful: "
        my jset DROPPED_SUCCESS " Dropped Successfully"
        my jset SAVING "Saving: "
        my jset APPENDING "Appending: "
        my jset TABLE_LABEL "Table: "
        my jset BACKUP_SUCCESS " Backup Success"
        my jset ERROR_CREATING "Error Creating: "
        my jset TOTAL_LABEL " Total: "
        my jset SECTION_LABEL " Section: "
        my jset DASH " - "
        my jset PORTION_RESTORED " Portion Restored"
        my jset specialCharArray [jarrayfrom [list [scan "\n" %c] [scan "\f" %c] [scan "\r" %c]] {CHAR}]
        my jset NEW_LINE "\\n"
        my jset stringUtil [::StringUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        my jset sqlStrings [::SqlStrings::getInstance]
        return
    }

    constructor {} {
        my initDefaults_AbSqlTableUtil
        next
        my initFields_AbSqlTableUtil
    }
    
    

    method getOutputStream {backupPath tableName} {
        my variable logUtil METHOD_GET_OUTPUT_STREAM
        try {
            set fileName [string cat $tableName [my jget EXTENSION]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [string cat [my jget SAVING] $tableName] [self] $METHOD_GET_OUTPUT_STREAM
            }
            set backupFilePath [::AbPath new $backupPath $fileName]
            set backupFile [::AbFile::createAbFile $backupFilePath]
            if {[$backupFile exists]} {
                my backupFile $backupFilePath $backupPath $tableName
                $backupFile delete
            }
            $backupFile createNewFile
            set outputStream [::AbFileOutputStream new $backupFile]
            return $outputStream
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put "Create File" [self] $METHOD_GET_OUTPUT_STREAM $e
            }
            return {}
        }
    }
    

    method backupFile {path backupPath tableName} {
        my variable logUtil METHOD_BACKUP_FILE
        try {
            set calendar [::Calendar::getInstance]
            set timeLong [$calendar getTimeInMillis]
            set time [jstr $timeLong]
            set stringBuffer [::StringMaker new]
            set fileName [string cat $tableName [my jget EXTENSION]]
            $stringBuffer append $backupPath
            $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
            $stringBuffer append $time
            set backupAbPath [::AbPath new [jstr $stringBuffer]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append [my jget SAVING_BACKUP_PATH]
                $stringBuffer append [$backupAbPath toFileSystemString]
                $stringBuffer append [my jget FILE_LABEL]
                $stringBuffer append $fileName
                $logUtil putF [jstr $stringBuffer] [self] $METHOD_BACKUP_FILE
            }
            ::Directory::create $backupAbPath
            set backupFileBak [::AbFile::createAbFile [$backupAbPath toFileSystemString]]
            $backupFileBak createNewFile
            [::FileUtil::getInstance] copy $path $backupAbPath
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] $METHOD_BACKUP_FILE $e
            }
            return false
        }
    }
    

    method convertNewLines {value} {
        set stringBuffer [::StringMaker new]
        set index 0
        set lastIndex 0
        while {[expr {$index < [string length $value]}]} {
            set index [jstringfind $value [jchar [[my jget specialCharArray] get 0]] first $lastIndex]
            if {[expr {$index != [expr {-1}]}]} {
                set nextLine [jsubstring $value $lastIndex [jint [expr {$index - 1}]]]
                $stringBuffer append $nextLine
                $stringBuffer append [my jget NEW_LINE]
                set lastIndex [jint [expr {$index + 1}]]
            } else {
                break
            }
        }
        if {[expr {$lastIndex < [string length $value]}]} {
            $stringBuffer append [jsubstring $value $lastIndex [string length $value]]
        }
        return [jstr $stringBuffer]
    }
    

    method backupTable {abSqlTable} {
        my variable logUtil METHOD_BACKUP_TABLE TABLE_LABEL sqlStrings
        set tableName [$abSqlTable getTableName]
        try {
            set count 0
            set sqlStatement [string cat [$sqlStrings jget SELECT_ALL_FROM] $tableName]
            set path [string cat [::URLGLOBALS::getMainPath] [[::PATH_GLOBALS::getInstance] jget BACKUP_PATH]]
            if {[expr {![::Directory::create [::AbPath new $path]]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $logUtil putF [string cat [my jget ERROR_CREATING] $path] [self] $METHOD_BACKUP_TABLE
                }
            }
            set rset [$abSqlTable executeSQLStatement $sqlStatement]
            set rsmd [$rset getMetaData]
            set colNum [$rsmd getColumnCount]
            set QUERY_START [jstr [[[[::StringBuilder new] append [$sqlStrings jget INSERT_INTO]] append $tableName] append [$sqlStrings jget VALUES]]]
            set stringBuffer [::StringMaker new]
            set outputStream [my getOutputStream $path $tableName]
            while {[$rset next]} {
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append $QUERY_START
                for {set i 1} {[expr {$i < $colNum}]} {jpostincr i 1} {
                    set value [$rset getString $i]
                    $stringBuffer append [my convertNewLines $value]
                    $stringBuffer append [$sqlStrings jget SINGLE_QUOTE_COMMA_SEP]
                }
                $stringBuffer append [$rset getString $colNum]
                $stringBuffer append [my jget END]
                set sqlStatementLine [jstr $stringBuffer]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                    $logUtil putF [string cat [my jget APPENDING] $sqlStatementLine] [self] $METHOD_BACKUP_TABLE
                }
                $outputStream write [jgetbytes $sqlStatementLine]
            }
            [::StreamUtil::getInstance] close $outputStream
            return [string cat [string cat $TABLE_LABEL $tableName] [my jget BACKUP_SUCCESS]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put "Backup Table Failed\nSQL Statement" [self] $METHOD_BACKUP_TABLE $e
            }
            return [string cat [string cat $TABLE_LABEL $tableName] " Backup Failed"]
        }
    }
    

    method restoreTable {abSqlTable portion} {
        my variable logUtil METHOD_RESTORE_TABLE TABLE_LABEL
        set tableName [$abSqlTable getTableName]
        try {
            set path [string cat [::URLGLOBALS::getMainPath] [[::PATH_GLOBALS::getInstance] jget BACKUP_PATH]]
            set current [junbox [$portion getCurrent] intValue]
            if {[expr {$current == 0}]} {
                if {[::Directory::create [::AbPath new $path]]} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                        $logUtil putF [string cat [my jget ERROR_CREATING] $path] [self] $METHOD_RESTORE_TABLE
                    }
                }
            }
            set backupFile [::AbFile::createAbFile $path [string cat $tableName [my jget EXTENSION]]]
            set bufferedLineReader [::BufferedLineReader new $backupFile]
            set size [$bufferedLineReader getSize]
            set section [jlong [expr {[jdiv $size [junbox [$portion getTotal] intValue]] + 1}]]
            set start [jlong [expr {$section * $current}]]
            set end [jlong [expr {$start + $section}]]
            if {[expr {$end > $size}]} {
                set end $size
            }
            set stringBuffer [::StringMaker new]
            $stringBuffer append [my jget TOTAL_LABEL]
            $stringBuffer append $size
            $stringBuffer append [my jget SECTION_LABEL]
            $stringBuffer append $start
            $stringBuffer append [my jget DASH]
            $stringBuffer append $end
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGING]]} {
                $logUtil putF [jstr $stringBuffer] [self] $METHOD_RESTORE_TABLE
            }
            $bufferedLineReader readUpToLines $start
            set line [[my jget stringUtil] jget EMPTY_STRING]
            while {[expr {[expr {[$bufferedLineReader getCurrent] < $end}] && [$bufferedLineReader ready]}]} {
                set line [$bufferedLineReader readLine]
                if {[expr {[string length $line] > 1}]} {
                    $abSqlTable executeSQLStatement $line
                }
            }
            $stringBuffer append [[my jget commonSeps] jget SPACE]
            $stringBuffer append $TABLE_LABEL
            $stringBuffer append $tableName
            $stringBuffer append [my jget PORTION_RESTORED]
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLLOGGINGERROR]]} {
                $logUtil put "Restore Table Failed\nSQL Statement" [self] $METHOD_RESTORE_TABLE $e
            }
            set stringBuffer [::StringMaker new]
            $stringBuffer append $TABLE_LABEL
            $stringBuffer append $tableName
            $stringBuffer append " Restoration Failed"
            return [jstr $stringBuffer]
        }
    }
}
jregisterclass {org.allbinary.logic.communication.sql.AbSqlTableUtil} ::AbSqlTableUtil

namespace eval ::AbSqlTableUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AbSqlTableUtil new]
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
        return [::AbSqlTableUtil::staticGet_instance]
    }
}


