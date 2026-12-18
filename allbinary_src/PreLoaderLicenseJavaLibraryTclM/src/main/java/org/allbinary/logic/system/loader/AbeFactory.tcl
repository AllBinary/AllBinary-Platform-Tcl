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

if {[info object isa class ::AbeFactory]} {
    oo::define ::AbeFactory superclass ::JObject
} else {
oo::class create ::AbeFactory {
    superclass ::JObject
}
}

oo::define ::AbeFactory {
    method initDefaults_AbeFactory {} {
        my variable logUtil useCustomLoader
        set logUtil {}
        set useCustomLoader false
    }
    method initFields_AbeFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset useCustomLoader false
        return
    }
    
    
    constructor {} {
        my initDefaults_AbeFactory
        next
        my initFields_AbeFactory
    }
    
    method getInstance {args} {
        if {[llength $args] == 2} {
            lassign $args abeClientInformation className
        my variable logUtil
        try {
            return [[my getClass $abeClientInformation $className] newInstance]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget LOADERERROR]]} {
                $logUtil put [string cat "Failure for: " $className] [self] "getInstance(classname)" $e
            }
            ::error $e
        }
            return
        }
        if {[llength $args] == 4} {
            lassign $args abeClientInformation className classes params
        my variable logUtil
        set constructor {}
        try {
            set parent [::WebappClassLoaderInfo::getLoader]
            if {[my jget useCustomLoader]} {
                set loader [::AbeClassLoader new $parent [[::AbKeys::getInstance] getKey $abeClientInformation $className]]
                set myClass [$loader loadClass $className]
                set constructor [$myClass getConstructor $classes]
                return [$constructor newInstance $params]
            } else {
                set myClass [$parent loadClass $className]
                set constructor [$myClass getConstructor $classes]
                return [$constructor newInstance $params]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget LOADERERROR]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Failure for: "
                $stringBuffer append $className
                $stringBuffer append [[::CommonSeps::getInstance] jget SPACE]
                $stringBuffer append [::ConstructorUtil::view $constructor [[::CommonSeps::getInstance] jget NEW_LINE]]
                $logUtil put [jstr $stringBuffer] [self] "getInstance(className,params)" $e
            }
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method getClass {abeClientInformation className} {
        my variable logUtil
        try {
            set parent [::WebappClassLoaderInfo::getLoader]
            if {[my jget useCustomLoader]} {
                set loader [::AbeClassLoader new $parent [[::AbKeys::getInstance] getKey $abeClientInformation $className]]
                set c [$loader loadClass $className]
                return $c
            } else {
                set c [$parent loadClass $className]
                return $c
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget LOADERERROR]]} {
                $logUtil put [string cat "Failure for: " $className] [self] "getClass(className)" $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.system.loader.AbeFactory} ::AbeFactory

namespace eval ::AbeFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AbeFactory new]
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
        return [::AbeFactory::staticGet_instance]
    }
}


