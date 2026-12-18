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
# package org.allbinary.log

if {[info object isa class ::FileLog]} {
    oo::define ::FileLog superclass ::JObject
} else {
oo::class create ::FileLog {
    superclass ::JObject
}
}

oo::define ::FileLog {
    method initDefaults_FileLog {} {
    }
    method initFields_FileLog {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
    
    
    
    
}
jregisterclass {org.allbinary.log.FileLog} ::FileLog

namespace eval ::FileLog {
    variable stringUtilValue {}
    variable stringUtilSet 0
    proc staticGet_stringUtil {} {
        variable stringUtilValue
        variable stringUtilSet
        if {!$stringUtilSet} {
            set stringUtilSet 1
            set stringUtilValue [::StringUtil::getInstance]
        }
        return $stringUtilValue
    }
    proc staticSet_stringUtil {value} {
        variable stringUtilValue
        variable stringUtilSet
        set stringUtilSet 1
        set stringUtilValue $value
    }
    variable logLengthValue {}
    variable logLengthSet 0
    proc staticGet_logLength {} {
        variable logLengthValue
        variable logLengthSet
        if {!$logLengthSet} {
            set logLengthSet 1
            set logLengthValue 33000000
        }
        return $logLengthValue
    }
    proc staticSet_logLength {value} {
        variable logLengthValue
        variable logLengthSet
        set logLengthSet 1
        set logLengthValue $value
    }
    variable logPathValue {}
    variable logPathSet 0
    proc staticGet_logPath {} {
        variable logPathValue
        variable logPathSet
        if {!$logPathSet} {
            set logPathSet 1
            set logPathValue "g:\\log\\"
        }
        return $logPathValue
    }
    proc staticSet_logPath {value} {
        variable logPathValue
        variable logPathSet
        set logPathSet 1
        set logPathValue $value
    }
    variable extensionValue {}
    variable extensionSet 0
    proc staticGet_extension {} {
        variable extensionValue
        variable extensionSet
        if {!$extensionSet} {
            set extensionSet 1
            set extensionValue [jstringfrom "dat"]
        }
        return $extensionValue
    }
    proc staticSet_extension {value} {
        variable extensionValue
        variable extensionSet
        set extensionSet 1
        set extensionValue $value
    }
    variable fileNameValue {}
    variable fileNameSet 0
    proc staticGet_fileName {} {
        variable fileNameValue
        variable fileNameSet
        if {!$fileNameSet} {
            set fileNameSet 1
            set fileNameValue [jstringfrom [string cat "log." [::FileLog::staticGet_extension]]]
        }
        return $fileNameValue
    }
    proc staticSet_fileName {value} {
        variable fileNameValue
        variable fileNameSet
        set fileNameSet 1
        set fileNameValue $value
    }
    variable backupFileNameValue {}
    variable backupFileNameSet 0
    proc staticGet_backupFileName {} {
        variable backupFileNameValue
        variable backupFileNameSet
        if {!$backupFileNameSet} {
            set backupFileNameSet 1
            set backupFileNameValue [[::FileLog::staticGet_fileName] concat ".bak"]
        }
        return $backupFileNameValue
    }
    proc staticSet_backupFileName {value} {
        variable backupFileNameValue
        variable backupFileNameSet
        set backupFileNameSet 1
        set backupFileNameValue $value
    }
    variable ORG_ALLBINARYValue {}
    variable ORG_ALLBINARYSet 0
    proc staticGet_ORG_ALLBINARY {} {
        variable ORG_ALLBINARYValue
        variable ORG_ALLBINARYSet
        if {!$ORG_ALLBINARYSet} {
            set ORG_ALLBINARYSet 1
            set ORG_ALLBINARYValue "org.allbinary: "
        }
        return $ORG_ALLBINARYValue
    }
    proc staticSet_ORG_ALLBINARY {value} {
        variable ORG_ALLBINARYValue
        variable ORG_ALLBINARYSet
        set ORG_ALLBINARYSet 1
        set ORG_ALLBINARYValue $value
    }
    variable firstTimeValue {}
    variable firstTimeSet 0
    proc staticGet_firstTime {} {
        variable firstTimeValue
        variable firstTimeSet
        if {!$firstTimeSet} {
            set firstTimeSet 1
            set firstTimeValue true
        }
        return $firstTimeValue
    }
    proc staticSet_firstTime {value} {
        variable firstTimeValue
        variable firstTimeSet
        set firstTimeSet 1
        set firstTimeValue $value
    }
    variable logFileValue {}
    variable logFileSet 0
    proc staticGet_logFile {} {
        variable logFileValue
        variable logFileSet
        if {!$logFileSet} {
            set logFileSet 1
            set logFileValue [::File new [::FileLog::staticGet_logPath] [::FileLog::staticGet_fileName]]
        }
        return $logFileValue
    }
    proc staticSet_logFile {value} {
        variable logFileValue
        variable logFileSet
        set logFileSet 1
        set logFileValue $value
    }
    variable logFileBakValue {}
    variable logFileBakSet 0
    proc staticGet_logFileBak {} {
        variable logFileBakValue
        variable logFileBakSet
        if {!$logFileBakSet} {
            set logFileBakSet 1
            set logFileBakValue {}
        }
        return $logFileBakValue
    }
    proc staticSet_logFileBak {value} {
        variable logFileBakValue
        variable logFileBakSet
        set logFileBakSet 1
        set logFileBakValue $value
    }
    variable fileOutValue {}
    variable fileOutSet 0
    proc staticGet_fileOut {} {
        variable fileOutValue
        variable fileOutSet
        if {!$fileOutSet} {
            set fileOutSet 1
            set fileOutValue {}
        }
        return $fileOutValue
    }
    proc staticSet_fileOut {value} {
        variable fileOutValue
        variable fileOutSet
        set fileOutSet 1
        set fileOutValue $value
    }
    variable backupIndexValue {}
    variable backupIndexSet 0
    proc staticGet_backupIndex {} {
        variable backupIndexValue
        variable backupIndexSet
        if {!$backupIndexSet} {
            set backupIndexSet 1
            set backupIndexValue 0
        }
        return $backupIndexValue
    }
    proc staticSet_backupIndex {value} {
        variable backupIndexValue
        variable backupIndexSet
        set backupIndexSet 1
        set backupIndexValue $value
    }
    proc createLogFile {} {
        try {
            ::FileLog::staticSet_logFile [::File new [::FileLog::staticGet_logPath] [::FileLog::staticGet_fileName]]
            if {[expr {![::FileLog::staticGet_firstTime]}]} {
                ::FileLog::staticSet_fileOut [::BufferedWriter new [::FileWriter new [::FileLog::staticGet_logFile]]]
            } else {
                ::FileLog::staticSet_firstTime false
                set raFile [::RandomAccessFile new [::FileLog::staticGet_logFile] "rw"]
                $raFile seek [$raFile length]
                ::FileLog::staticSet_fileOut [::BufferedWriter new [::FileWriter new [$raFile getFD]]]
            }
            set canWrite [[::FileLog::staticGet_logFile] canWrite]
            return $canWrite
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            puts [jstr [string cat "Error Creating Log: " [jstr $e]]]
            return false
        }
    }
    proc createLogFileBackup {} {
        try {
            set stringMaker [::StringMaker new]
            ::FileLog::staticSet_logFileBak [::File new [::FileLog::staticGet_logPath] [jstr [[[$stringMaker append [::FileLog::staticGet_backupFileName]] append [[::CommonSeps::getInstance] jget PERIOD]] appendint [::FileLog::staticGet_backupIndex]]]]
            while {[[::FileLog::staticGet_logFileBak] isFile]} {
                jstaticinc ::FileLog backupIndex 1 true
                $stringMaker delete 0 [$stringMaker length]
                ::FileLog::staticSet_logFileBak [::File new [::FileLog::staticGet_logPath] [jstr [[[$stringMaker append [::FileLog::staticGet_backupFileName]] append [[::CommonSeps::getInstance] jget PERIOD]] appendint [::FileLog::staticGet_backupIndex]]]]
            }
            set line {}
            set tmpOut [::BufferedWriter new [::FileWriter new [::FileLog::staticGet_logFileBak]]]
            set tmpIn [::BufferedReader new [::FileReader new [::FileLog::staticGet_logFile]]]
            while {[$tmpIn ready]} {
                set line [$tmpIn readLine]
                $tmpOut write $line 0 [string length $line]
                $tmpOut newLine
            }
            $tmpOut flush
            $tmpOut close
            $tmpIn close
            [::FileLog::staticGet_logFile] delete
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            puts [jstr [string cat "Error Creating Backup: " [jstr $e]]]
            return false
        }
    }
    proc put {args} {
        if {[llength $args] == 3 && [joverload $args {String Any String}]} {return [put_overload0 {*}$args]}
        if {[llength $args] == 4 && [joverload $args {String Any String Throwable}]} {return [put_overload1 {*}$args]}
        if {[llength $args] == 3 && [joverload $args {String String String}]} {return [put_overload2 {*}$args]}
        if {[llength $args] == 4 && [joverload $args {String String String Exception}]} {return [put_overload3 {*}$args]}
        if {[llength $args] ni {3 4 3 4}} {::error [jexception NoSuchMethodError "put with [llength $args] arguments"]}
        ::error "No matching overload for put"
    }
    proc put_overload0 {specialMessage anyType functionName} {
        return [::FileLog::put $specialMessage $anyType $functionName {}]
    }
    proc put_overload1 {specialMessage anyType functionName exception} {
        try {
            if {[expr {[::FileLog::staticGet_firstTime] == true}]} {
                ::FileLog::createLogFileBackup
                if {[expr {[::FileLog::createLogFile] == false}]} {
                    return [jstringfrom "Log File Creation Error"]
                }
            }
            set length [[::FileLog::staticGet_logFile] length]
            if {[expr {$length > [::FileLog::staticGet_logLength]}]} {
                if {[expr {[expr {![::FileLog::createLogFileBackup]}] || [expr {[::FileLog::createLogFile] == false}]}]} {
                    return [jstringfrom "Couldn't Create a Backup file"]
                }
            }
            set className [jstringfrom [[::FileLog::staticGet_stringUtil] jget NULL_STRING]]
            if {[expr {$functionName eq {}}]} {
                set functionName [jstringfrom [[::FileLog::staticGet_stringUtil] jget NULL_STRING]]
            }
            if {[expr {$specialMessage eq {}}]} {
                set specialMessage [jstringfrom [[::FileLog::staticGet_stringUtil] jget NULL_STRING]]
            }
            if {[expr {[jclassname $anyType] ne {}}]} {
                set className [jstringfrom [jclassname $anyType]]
            }
            set message [[::LogFormatUtil::getInstance] get $className $functionName $specialMessage $exception]
            [::FileLog::staticGet_fileOut] write $message 0 [string length $message]
            [::FileLog::staticGet_fileOut] newLine
            [::FileLog::staticGet_fileOut] flush
            return [jstringfrom [string cat [::FileLog::staticGet_ORG_ALLBINARY] $message]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return [jstringfrom [string cat "Error: " [jstr $e]]]
        }
    }
    proc put_overload2 {specialMessage className functionName} {
        return [::FileLog::put $specialMessage $className $functionName {}]
    }
    proc put_overload3 {specialMessage className functionName exception} {
        try {
            if {[expr {[::FileLog::staticGet_firstTime] == true}]} {
                ::FileLog::createLogFileBackup
                if {[expr {[::FileLog::createLogFile] == false}]} {
                    return [jstringfrom "Log File Creation Error"]
                }
            }
            set length [[::FileLog::staticGet_logFile] length]
            if {[expr {$length > [::FileLog::staticGet_logLength]}]} {
                if {[expr {[expr {![::FileLog::createLogFileBackup]}] || [expr {[::FileLog::createLogFile] == false}]}]} {
                    return [jstringfrom "Couldn't Create a Backup file"]
                }
            }
            if {[expr {$functionName eq {}}]} {
                set functionName [jstringfrom [[::FileLog::staticGet_stringUtil] jget NULL_STRING]]
            }
            if {[expr {$specialMessage eq {}}]} {
                set specialMessage [jstringfrom [[::FileLog::staticGet_stringUtil] jget NULL_STRING]]
            }
            set message [[::LogFormatUtil::getInstance] get $className $functionName $specialMessage $exception]
            [::FileLog::staticGet_fileOut] write $message 0 [string length $message]
            [::FileLog::staticGet_fileOut] newLine
            [::FileLog::staticGet_fileOut] flush
            return [jstringfrom [string cat [::FileLog::staticGet_ORG_ALLBINARY] $message]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return [jstringfrom [string cat "Error: " [jstr $e]]]
        }
    }
    proc getFilePath {} {
        return [string cat [::FileLog::staticGet_logPath] [::FileLog::staticGet_fileName]]
    }
}


