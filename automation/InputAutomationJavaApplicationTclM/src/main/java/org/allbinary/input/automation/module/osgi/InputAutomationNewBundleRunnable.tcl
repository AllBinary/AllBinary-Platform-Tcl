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
# package org.allbinary.input.automation.module.osgi

if {[info object isa class ::InputAutomationNewBundleRunnable]} {
    oo::define ::InputAutomationNewBundleRunnable superclass ::JObject
} else {
oo::class create ::InputAutomationNewBundleRunnable {
    superclass ::JObject
}
}

oo::define ::InputAutomationNewBundleRunnable {
    method initDefaults_InputAutomationNewBundleRunnable {} {
        my variable logUtil commonStrings inputAutomationBundleActivator running fileBasicArrayList
        set logUtil {}
        set commonStrings {}
        set inputAutomationBundleActivator {}
        set running false
        set fileBasicArrayList {}
    }
    method initFields_InputAutomationNewBundleRunnable {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        return
    }
    
    constructor {inputAutomationBundleActivator} {
        my initDefaults_InputAutomationNewBundleRunnable
        next
        my initFields_InputAutomationNewBundleRunnable
        my jset inputAutomationBundleActivator $inputAutomationBundleActivator
        my jset fileBasicArrayList [::BasicArrayListD new]
    }
    

    method setThread {thread} {
    }
    

    method isRunning {} {
        return [my jget running]
    }
    

    method setRunning {running} {
        my jset running $running
    }
    

    method updateModules {} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "updateModules"
        set list [my findNewModules]
        set size [$list size]
        set bundle {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set bundle [my install [$list get $index]]
            if {[expr {$bundle ne {}}]} {
                $bundle start [::InputAutomationNewBundleRunnable::staticGet_MODULES_START_LEVEL]
            }
        }
    }
    

    method getAllJarSymbolicNameHashMap {} {
        my variable logUtil
        $logUtil putF [[my jget commonStrings] jget START] [self] "getAllJarSymbolicNameHashMap"
        set hashMap [[::StdUtil::getInstance] createHashMap]
        set jarFileBasicArrayList [my getJarModuleFileBasicArrayList]
        $logUtil putF [string cat "Jar Module Files: " [jstr $jarFileBasicArrayList]] [self] "getAllJarSymbolicNameHashMap"
        set size [$jarFileBasicArrayList size]
        set file {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set file [$jarFileBasicArrayList get $index]
            if {[expr {![$file isDirectory]}]} {
                set fileInputStream [::FileInputStream new $file]
                set jarInputStream [::JarInputStream new $fileInputStream]
                set manifest [$jarInputStream getManifest]
                if {[expr {$manifest eq {}}]} {
                } else {
                    set symbolicName [[$manifest getMainAttributes] getValue [::Constants::staticGet_BUNDLE_SYMBOLICNAME]]
                    if {[expr {$symbolicName ne {}}]} {
                        $hashMap put $symbolicName [::URL new [string cat [::InputAutomationNewBundleRunnable::staticGet_FILE] [$file getAbsolutePath]]]
                    }
                }
            }
        }
        return $hashMap
    }
    

    method getJarModuleFileBasicArrayList {} {
        my variable logUtil
        $logUtil putF [[my jget commonStrings] jget START] [self] "getJarModuleFileBasicArrayList"
        set baseJarPath [::System::getProperty [::InputAutomationNewBundleRunnable::staticGet_JAR_DIR_PROP]]
        if {[jstartswith $baseJarPath [::InputAutomationNewBundleRunnable::staticGet_FILE]]} {
            set baseJarPath [jsubstring $baseJarPath [[::InputAutomationNewBundleRunnable::staticGet_FILE] length]]
        }
        set jarFileFilter [::BasicFileFilterUtil::getInstance ".jar"]
        set path [string cat $baseJarPath [::InputAutomationNewBundleRunnable::staticGet_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH]]
        $logUtil putF [string cat "Path: " $path] [self] "getJarModuleFileBasicArrayList"
        set file [::File new $path]
        $logUtil putF [string cat [string cat [string cat "File: " [$file getAbsolutePath]] " isDirectory: "] [jstr [$file isDirectory]]] [self] "getJarModuleFileBasicArrayList"
        return [[::SubDirectory::getInstance] search $jarFileFilter [::FileWrapperUtil::wrapFile $file]]
    }
    

    method getInstalledJarSymbolicNameBasicArrayList {} {
        my variable logUtil
        $logUtil putF [[my jget commonStrings] jget START] [self] "getInstalledJarSymbolicNameBasicArrayList"
        set vector [::BasicArrayListD new]
        set bundleContext [::InputAutomationBundleActivator::getBundleContext]
        set bundleArray [$bundleContext getBundles]
        if {[expr {$bundleArray ne {}}]} {
            $logUtil putF [string cat "bundleArray: " [jstr [$bundleArray length]]] [self] "getInputAutomationModuleServices"
            for {set index 0} {[expr {$index < [$bundleArray length]}]} {jpostincr index 1} {
                set bundle [$bundleArray get $index]
                $vector add [$bundle getSymbolicName]
            }
        }
        return $vector
    }
    

    method isInstalled {symbolicName} {
        [my jget logUtil] putF [string cat [[::CommonLabels::getInstance] jget START] $symbolicName] [self] "isInstalled"
        set list [my getInstalledJarSymbolicNameBasicArrayList]
        set size [$list size]
        set nextSymbolicName {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set nextSymbolicName [$list get $index]
            if {[expr {[jcompareto $nextSymbolicName $symbolicName] == 0}]} {
                return true
            }
        }
        return false
    }
    

    method findNewModules {} {
        my variable logUtil
        $logUtil putF [[my jget commonStrings] jget START] [self] "findNewModules"
        set vector [::BasicArrayListD new]
        set hashMap [my getAllJarSymbolicNameHashMap]
        $logUtil putF [string cat "All: " [jstr $hashMap]] [self] "findNewModules"
        set set [$hashMap keySet]
        set symbolicNameArray [$set toArray]
        set size [$symbolicNameArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set symbolicName [$symbolicNameArray get $index]
            if {[expr {![my isInstalled $symbolicName]}]} {
                $vector add [$hashMap get $symbolicName]
            }
        }
        return $vector
    }
    

    method install {url} {
        [my jget logUtil] putF [string cat [[::CommonLabels::getInstance] jget START] [jstr $url]] [self] "install"
        set bundleContext [::InputAutomationBundleActivator::getBundleContext]
        return [$bundleContext installBundle [jstr $url]]
    }
    

    method run {} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget RUN]
            my setRunning true
            set timeHelper [::TimeDelayHelper new 1000]
            while {[my isRunning]} {
                $timeHelper setStartTimeTNT
                $logUtil putF [string cat [[::CommonLabels::getInstance] jget ELAPSED] [jstr [$timeHelper getElapsedTNT]]] [self] [$commonStrings jget RUN]
                my updateModules
                break
            }
            $logUtil putF [$commonStrings jget END] [self] [$commonStrings jget RUN]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.input.automation.module.osgi.InputAutomationNewBundleRunnable} ::InputAutomationNewBundleRunnable {::RunnableInterface}

namespace eval ::InputAutomationNewBundleRunnable {
    variable FILEValue {}
    variable FILESet 0
    proc staticGet_FILE {} {
        variable FILEValue
        variable FILESet
        if {!$FILESet} {
            set FILESet 1
            set FILEValue "file:"
        }
        return $FILEValue
    }
    proc staticSet_FILE {value} {
        variable FILEValue
        variable FILESet
        set FILESet 1
        set FILEValue $value
    }
    variable JAR_DIR_PROPValue {}
    variable JAR_DIR_PROPSet 0
    proc staticGet_JAR_DIR_PROP {} {
        variable JAR_DIR_PROPValue
        variable JAR_DIR_PROPSet
        if {!$JAR_DIR_PROPSet} {
            set JAR_DIR_PROPSet 1
            set JAR_DIR_PROPValue "org.knopflerfish.gosg.jars"
        }
        return $JAR_DIR_PROPValue
    }
    proc staticSet_JAR_DIR_PROP {value} {
        variable JAR_DIR_PROPValue
        variable JAR_DIR_PROPSet
        set JAR_DIR_PROPSet 1
        set JAR_DIR_PROPValue $value
    }
    variable INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHValue {}
    variable INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHSet 0
    proc staticGet_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH {} {
        variable INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHValue
        variable INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHSet
        if {!$INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHSet} {
            set INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHSet 1
            set INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHValue "ia/auto"
        }
        return $INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHValue
    }
    proc staticSet_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH {value} {
        variable INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHValue
        variable INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHSet
        set INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHSet 1
        set INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATHValue $value
    }
    variable MODULES_START_LEVELValue {}
    variable MODULES_START_LEVELSet 0
    proc staticGet_MODULES_START_LEVEL {} {
        variable MODULES_START_LEVELValue
        variable MODULES_START_LEVELSet
        if {!$MODULES_START_LEVELSet} {
            set MODULES_START_LEVELSet 1
            set MODULES_START_LEVELValue 8
        }
        return $MODULES_START_LEVELValue
    }
    proc staticSet_MODULES_START_LEVEL {value} {
        variable MODULES_START_LEVELValue
        variable MODULES_START_LEVELSet
        set MODULES_START_LEVELSet 1
        set MODULES_START_LEVELValue $value
    }
}


