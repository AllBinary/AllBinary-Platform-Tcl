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
# package org.allbinary.logic.java.jar

if {[info object isa class ::JarUtil]} {
    oo::define ::JarUtil superclass ::JObject
} else {
oo::class create ::JarUtil {
    superclass ::JObject
}
}

oo::define ::JarUtil {
    method initDefaults_JarUtil {} {
        my variable jarURL
        set jarURL {}
    }
    method initFields_JarUtil {} {
        
        return
    }
    
    constructor {jarURL} {
        my initDefaults_JarUtil
        next
        my jset jarURL $jarURL
    }
    

    method show {} {
        set cache [jarray 1024 0 {BYTE}]
        try {
            set conn [[my jget jarURL] openConnection]
            set jis [::JarInputStream new [$conn getInputStream]]
            while {true} {
                set entry [$jis getNextJarEntry]
                if {[expr {$entry ne {}}]} {
                    if {[expr {![$entry isDirectory]}]} {
                        set offset 0
                        set i 0
                        while {[expr {[set i [$jis read $cache $offset [jint [expr {[$cache length] - $offset}]]]] != [expr {-1}]}]} {
                            set offset [jint [expr {$offset + $i}]]
                            if {[expr {$offset >= [$cache length]}]} {
                                set newcache [jarray [jint [expr {[$cache length] + 1024}]] 0 {BYTE}]
                                jarraycopy $cache 0 $newcache 0 [$cache length]
                                set cache $newcache
                            }
                        }
                        set tmp [jarray $offset 0 {BYTE}]
                        jarraycopy $cache 0 $tmp 0 $offset
                        puts [jstr [$entry getName]]
                    }
                } else {
                    break
                }
            }
        } on error {ex jcatchOptions} {
            set ex [jcaughtThrowable $ex $jcatchOptions]
            puts [jstr $ex]
            $ex printStackTrace
        }
    }
    
}
jregisterclass {org.allbinary.logic.java.jar.JarUtil} ::JarUtil

namespace eval ::JarUtil {
    proc main {args} {
        [::JarUtil new [::URL new "file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar"]] show
    }
}


