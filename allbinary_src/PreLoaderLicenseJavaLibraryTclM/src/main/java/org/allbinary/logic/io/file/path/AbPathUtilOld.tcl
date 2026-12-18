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
# package org.allbinary.logic.io.file.path

#Used to correct user input for paths
if {[info object isa class ::AbPathUtilOld]} {
    oo::define ::AbPathUtilOld superclass ::JObject
} else {
oo::class create ::AbPathUtilOld {
    superclass ::JObject
}
}

oo::define ::AbPathUtilOld {
    method initDefaults_AbPathUtilOld {} {
        my variable logUtil abPathData filePathData
        set logUtil {}
        set abPathData {}
        set filePathData {}
    }
    method initFields_AbPathUtilOld {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset abPathData [::AbPathData::getInstance]
        my jset filePathData [::FilePathData::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_AbPathUtilOld
        next
        my initFields_AbPathUtilOld
    }
    
    method getExtension {args} {
        if {[llength $args] == 1 && [joverload $args {AbFilePath}]} {
            lassign $args abFilePath
        return [my getExtension [jstr $abFilePath]]
            return
        }
        if {[llength $args] == 1 && [joverload $args {AbPath}]} {
            lassign $args abPath
        return [my getExtension [jstr $abPath]]
            return
        }
        if {[llength $args] == 1 && [joverload $args {String}]} {
            lassign $args filePath
        if {[expr {[string length $filePath] < [::AbPathUtilOld::staticGet_MIN]}]} {
            ::error [jexception Exception "Could not be a file path since its less that 4 characters"]
        }
        set beginIndex [jint [expr {[string length $filePath] - [::AbPathUtilOld::staticGet_MIN]}]]
        set extension [jsubstring $filePath [jint [expr {$beginIndex + 1}]]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "FileExtension: " $extension] [self] "getExtension()"
        }
        return $extension
            return
        }
        return [next {*}$args]
    }
    
    
    
    method getWithoutExtension {args} {
        if {[llength $args] == 1 && [joverload $args {AbFilePath}]} {
            lassign $args abFilePath
        return [my getWithoutExtension [jstr $abFilePath]]
            return
        }
        if {[llength $args] == 1 && [joverload $args {AbPath}]} {
            lassign $args abPath
        return [my getWithoutExtension [jstr $abPath]]
            return
        }
        if {[llength $args] == 1 && [joverload $args {String}]} {
            lassign $args filePath
        if {[expr {[string length $filePath] < [::AbPathUtilOld::staticGet_MIN]}]} {
            ::error [jexception Exception "Could not be a file path since its less that 4 characters"]
        }
        set endIndex [jint [expr {[string length $filePath] - [::AbPathUtilOld::staticGet_MIN]}]]
        set pathWithoutExtension [jsubstring $filePath 0 $endIndex]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "FileWithoutExtension: " $pathWithoutExtension] [self] "getWithoutExtension()"
        }
        return $pathWithoutExtension
            return
        }
        return [next {*}$args]
    }
    
    
    

    method isValid {path} {
        if {[my isValidStart $path]} {
            if {[my isValidEnd $path]} {
                return true
            }
        }
        return false
    }
    

    method isValidStart {path} {
        if {[expr {[scan [string index $path 0] %c] == [[my jget abPathData] jget SEPARATORCHAR]}]} {
            return true
        } else {
            return false
        }
    }
    

    method isValidEnd {path} {
        if {[[::StringValidationUtil::getInstance] isEmpty $path]} {
            return false
        }
        if {[expr {[scan [string index $path [jint [expr {[string length $path] - 1}]]] %c] == [[my jget abPathData] jget SEPARATORCHAR]}]} {
            return true
        } else {
            return false
        }
    }
    

    method adjustStart {path} {
        if {[expr {![my isValidStart $path]}]} {
            set path [string cat [[my jget abPathData] jget SEPARATOR] $path]
        }
        return $path
    }
    

    method adjustEnd {path} {
        if {[expr {![my isValidEnd $path]}]} {
            set path [string cat $path [[my jget abPathData] jget SEPARATOR]]
        }
        return $path
    }
    

    method adjust {path} {
        my variable abPathData
        if {[[::StringValidationUtil::getInstance] isEmpty $path]} {
            return [$abPathData jget SEPARATOR]
        }
        if {[expr {[jstringfind $path "\\" first] >= 0}]} {
            set path [jreplace $path [scan "\\" %c] [$abPathData jget SEPARATORCHAR]]
        }
        return $path
    }
    

    method getNameFromPath {categoryPath} {
        set endIndex [jstringfind $categoryPath [[my jget abPathData] jget SEPARATOR] last]
        if {[expr {$endIndex < 0}]} {
            set endIndex [jstringfind $categoryPath [jchar [[my jget filePathData] jget SEPARATORCHAR]] last]
        }
        if {[expr {$endIndex < 0}]} {
            return $categoryPath
        }
        if {[expr {[string length $categoryPath] == [jint [expr {$endIndex + 1}]]}]} {
            set categoryName [jsubstring $categoryPath 0 $endIndex]
            return [my getNameFromPath $categoryName]
        } else {
            set categoryName [jsubstring $categoryPath [jint [expr {$endIndex + 1}]]]
            return $categoryName
        }
    }
    

    method removeNameFromPath {categoryPath} {
        set endIndex [jstringfind $categoryPath [[my jget abPathData] jget SEPARATOR] last]
        if {[expr {$endIndex < 0}]} {
            set endIndex [jstringfind $categoryPath [jchar [[my jget filePathData] jget SEPARATORCHAR]] last]
        }
        if {[expr {$endIndex < 0}]} {
            return [::AbPath::createAbPath]
        }
        if {[expr {[string length $categoryPath] == [jint [expr {$endIndex + 1}]]}]} {
            return [my removeNameFromPath [jsubstring $categoryPath 0 [jint [expr {$endIndex - 1}]]]]
        } else {
            set categoryName [jsubstring $categoryPath 0 $endIndex]
            return [::AbPath new $categoryName [[::StringUtil::getInstance] jget EMPTY_STRING]]
        }
    }
}
jregisterclass {org.allbinary.logic.io.file.path.AbPathUtilOld} ::AbPathUtilOld

namespace eval ::AbPathUtilOld {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AbPathUtilOld new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    variable MINValue {}
    variable MINSet 0
    proc staticGet_MIN {} {
        variable MINValue
        variable MINSet
        if {!$MINSet} {
            set MINSet 1
            set MINValue 4
        }
        return $MINValue
    }
    proc staticSet_MIN {value} {
        variable MINValue
        variable MINSet
        set MINSet 1
        set MINValue $value
    }
    proc getInstance {} {
        return [::AbPathUtilOld::staticGet_instance]
    }
}


