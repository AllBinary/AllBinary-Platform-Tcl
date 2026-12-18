# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.env

if {[info object isa class ::RuntimeEnvironmentVariables]} {
    oo::define ::RuntimeEnvironmentVariables superclass ::JObject
} else {
oo::class create ::RuntimeEnvironmentVariables {
    superclass ::JObject
}
}

oo::define ::RuntimeEnvironmentVariables {
    method initDefaults_RuntimeEnvironmentVariables {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_RuntimeEnvironmentVariables {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_RuntimeEnvironmentVariables
        next
        my initFields_RuntimeEnvironmentVariables
    }
    

    method getTest1 {} {
        return [::System::getProperty "java.java.home"]
    }
    

    method getVariable {var} {
        set environmentVariables [my get]
        return [$environmentVariables getProperty $var]
    }
    

    method get {} {
        try {
            set process {}
            set environmentVariables [::Properties new]
            set operatingSystemInterface [[::OperatingSystemFactory::getInstance] getOperatingSystemInstance]
            set osName [$operatingSystemInterface getName]
            set linuxCommand "env"
            set windowsCommand "cmd.exe /c set"
            set solarisCommand $linuxCommand
            set operatingSystems [::OperatingSystems::getInstance]
            if {[expr {[jcompareto $osName [$operatingSystems jget LINUX]] == 0}]} {
                set process [[::Runtime::getRuntime] exec $linuxCommand]
            } elseif {[expr {[jstringfind $osName [$operatingSystems jget WINDOWS] first] >= 0}]} {
                set process [[::Runtime::getRuntime] exec $windowsCommand]
            } elseif {[expr {[jcompareto $osName [$operatingSystems jget SOLARIS]] == 0}]} {
                set process [[::Runtime::getRuntime] exec $solarisCommand]
            } else {
                ::error [jexception Exception {}]
            }
            set processInputStreamReader [::InputStreamReader new [$process getInputStream]]
            set bufferedReader [::BufferedReader new $processInputStreamReader]
            set keyValuePair {}
            while {[expr {[set keyValuePair [$bufferedReader readLine]] ne {}}]} {
                set index [jstringfind $keyValuePair [jchar [scan "=" %c]] first]
                set key [jsubstring $keyValuePair 0 $index]
                set value [jsubstring $keyValuePair [jint [expr {$index + 1}]]]
                $environmentVariables put $key $value
            }
            return $environmentVariables
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "get()" $e
            }
            return {}
        }
    }
    

    method getTempDir {} {
        try {
            return [::System::getProperty "java.io.tmpdir"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getTempDir()" $e
            }
            return {}
        }
    }
    

    method getLibraryPath {} {
        try {
            return [::System::getProperty "java.library.path"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getLibraryPath()" $e
            }
            return {}
        }
    }
    

    method getClassPath {} {
        try {
            return [::System::getProperty "java.class.path"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getClassPath()" $e
            }
            return {}
        }
    }
    

    method updateLibraryPath {libPath} {
        try {
            set existingPath [my getLibraryPath]
            ::System::setProperty "java.library.path" [string cat [string cat $libPath ":"] $existingPath]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "updateLibraryPath()" $e
            }
        }
    }
    

    method getUserHome {} {
        try {
            return [::System::getProperty "user.home"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getUserHome()" $e
            }
            return {}
        }
    }
    

    method getUserDir {} {
        try {
            return [::System::getProperty "user.dir"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getUserDir()" $e
            }
            return {}
        }
    }
    

    method set {} {
        try {
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "get()" $e
            }
        }
    }
    

    method setVariable {var val} {
        try {
            set process {}
            set operatingSystemInterface [[::OperatingSystemFactory::getInstance] getOperatingSystemInstance]
            set operatingSystems [::OperatingSystems::getInstance]
            set osName [$operatingSystemInterface getName]
            set windowsCommand [string cat [string cat [string cat "cmd.exe /c set" $var] "="] $val]
            if {[expr {[jcompareto $osName [$operatingSystems jget LINUX]] == 0}]} {
                ::error [jexception Exception {}]
            } elseif {[expr {[jstringfind $osName [$operatingSystems jget WINDOWS] first] >= 0}]} {
                set process [[::Runtime::getRuntime] exec $windowsCommand]
            } elseif {[expr {[jcompareto $osName [$operatingSystems jget SOLARIS]] == 0}]} {
                ::error [jexception Exception {}]
            } else {
                ::error [jexception Exception {}]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget OSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "setVariable()" $e
            }
        }
    }
}
jregisterclass {org.allbinary.logic.system.os.env.RuntimeEnvironmentVariables} ::RuntimeEnvironmentVariables

namespace eval ::RuntimeEnvironmentVariables {
}


