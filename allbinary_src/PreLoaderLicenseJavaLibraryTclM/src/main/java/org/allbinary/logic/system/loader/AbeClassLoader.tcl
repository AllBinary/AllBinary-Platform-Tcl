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
# package org.allbinary.logic.system.loader
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ClassLoader}

if {[info object isa class ::AbeClassLoader]} {
    oo::define ::AbeClassLoader superclass ::ClassLoader
} else {
oo::class create ::AbeClassLoader {
    superclass ::ClassLoader
}
}

oo::define ::AbeClassLoader {
    method initDefaults_AbeClassLoader {} {
        my variable logUtil abCryptUtil LOAD_CLASS ENCRYPTED_EXTENSION key
        set logUtil {}
        set abCryptUtil {}
        set LOAD_CLASS {}
        set ENCRYPTED_EXTENSION {}
        set key {}
    }
    method initFields_AbeClassLoader {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset abCryptUtil [::AbCryptUtil::getInstance]
        my jset LOAD_CLASS "loadClass"
        my jset ENCRYPTED_EXTENSION [string cat [[::AbPathData::getInstance] jget EXTENSION_SEP] "abc"]
        
        return
    }
    
    constructor {parent key} {
        my initDefaults_AbeClassLoader
        next $parent
        my initFields_AbeClassLoader
        my jset key $key
        ::AbeClassLoader::staticSet_PATH [string cat [::URLGLOBALS::getWebappPath] "WEB-INF/classes/"]
    }
    

    method findLoadedClass1 {name} {
        return [[::AbeClassLoader::staticGet_classes] get $name]
    }
    
    method loadClass {args} {
        if {[llength $args] == 1} {
            lassign $args name
        return [my loadClass $name false]
            return
        }
        if {[llength $args] == 2} {
            lassign $args name resolve
        my variable LOAD_CLASS
        set loadedWith "findLoadedClass1"
        set logBuffer [::LogBuffer new]
        try {
            set myClass [my findLoadedClass1 $name]
            if {[expr {$myClass eq {}}]} {
                try {
                    set loadedWith "super.loadClass"
                    set normalClass [my [jsupermethod [self class] loadClass] $name $resolve]
                    if {[expr {$normalClass ne {}}]} {
                        return $normalClass
                    }
                } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                    $logBuffer add [::LogFactory::getInstance [string cat [string cat [string cat "Failed to Load Class: " $name] "\nwith: "] $loadedWith] [self] $LOAD_CLASS $e]
                }
                set classBytes [my loadClassBytesFromFile $name]
                if {[expr {$classBytes eq {}}]} {
                    ::error [jexception ClassNotFoundException [string cat [string cat [string cat "My Bytes not loaded for: " $name] "\nwith: "] "loadClassBytes"]]
                }
                set myClass [my defineClass $name $classBytes 0 [$classBytes length]]
                if {[expr {$myClass eq {}}]} {
                    ::error [jexception ClassNotFoundException [string cat [string cat [string cat "My Class Not Defineable for: " $name] "\nwith: "] "loadClassBytes"]]
                }
                [::AbeClassLoader::staticGet_classes] put $name $myClass
            } else {
                $logBuffer add [::LogFactory::getInstanceF [string cat [string cat [string cat "Already Loaded: " $name] "\nwith: "] $loadedWith] [self] $LOAD_CLASS]
            }
            my resolveClass $myClass
            return $myClass
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget LOADERERROR]]} {
                $logBuffer logAll
                [my jget logUtil] put [string cat [string cat [string cat "Failure loading: " $name] "\nwith: "] $loadedWith] [self] $LOAD_CLASS $e
            }
            return {}
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method loadClassBytesFromFile {name} {
        my variable logUtil
        set in {}
        set cname [[::StringUtil::getInstance] jget EMPTY_STRING]
        try {
            set cname [string cat [string cat [::AbeClassLoader::staticGet_PATH] [jreplace $name [scan "." %c] [[::AbPathData::getInstance] jget SEPARATORCHAR]]] [my jget ENCRYPTED_EXTENSION]]
            set in [::FileInputStream new $cname]
            set decrypted [[my jget abCryptUtil] decrypt $in [my jget key]]
            return $decrypted
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget LOADERERROR]]} {
                $logUtil put [string cat [string cat [string cat "(Before LogBuffer Output) Failure loading Encrypted: " $name] " File: "] $cname] "AbeClassLoader" "loadClassBytes" $e
            }
            [::StreamUtil::getInstance] close $in
        }
        return {}
    }
    

    method oldLoadClass {name resolve} {
        my variable logUtil LOAD_CLASS
        set loadedWith "findLoadedClass1"
        try {
            set myClass [my findLoadedClass1 $name]
            if {[expr {$myClass eq {}}]} {
                try {
                    set loadedWith "super.loadClass"
                    set normalClass [my [jsupermethod [self class] loadClass] $name $resolve]
                    if {[expr {$normalClass ne {}}]} {
                        return $normalClass
                    }
                } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget LOADER]]} {
                        $logUtil putF [string cat [string cat [string cat "Failed Loaded Class: " $name] " with: "] $loadedWith] [self] $LOAD_CLASS
                    }
                }
                set loadedWith "loadClassBytes"
                set classBytes [my loadClassBytesFromFile $name]
                if {[expr {$classBytes eq {}}]} {
                    ::error [jexception ClassNotFoundException [string cat "Bytes not loaded for: " $name]]
                }
                set myClass [my defineClass $name $classBytes 0 [$classBytes length]]
                if {[expr {$myClass eq {}}]} {
                    ::error [jexception ClassNotFoundException [string cat "Class Not Defineable for: " $name]]
                }
                [::AbeClassLoader::staticGet_classes] put $name $myClass
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget LOADER]]} {
                    $logUtil putF [string cat [string cat [string cat "Already Loaded: " $name] " with: "] $loadedWith] [self] $LOAD_CLASS
                }
            }
            my resolveClass $myClass
            return $myClass
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget LOADERERROR]]} {
                $logUtil put [string cat "Failure loading: " $name] "AbeClassLoader" $LOAD_CLASS $e
            }
            return {}
        }
    }
}
jregisterclass {org.allbinary.logic.system.loader.AbeClassLoader} ::AbeClassLoader

namespace eval ::AbeClassLoader {
    variable classesValue {}
    variable classesSet 0
    proc staticGet_classes {} {
        variable classesValue
        variable classesSet
        if {!$classesSet} {
            set classesSet 1
            set classesValue [[::StdUtil::getInstance] createHashMap]
        }
        return $classesValue
    }
    proc staticSet_classes {value} {
        variable classesValue
        variable classesSet
        set classesSet 1
        set classesValue $value
    }
    variable PATHValue {}
    variable PATHSet 0
    proc staticGet_PATH {} {
        variable PATHValue
        variable PATHSet
        if {!$PATHSet} {
            set PATHSet 1
            set PATHValue {}
        }
        return $PATHValue
    }
    proc staticSet_PATH {value} {
        variable PATHValue
        variable PATHSet
        set PATHSet 1
        set PATHValue $value
    }
}


