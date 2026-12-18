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
# package org.allbinary.business.backup

if {[info object isa class ::BlisketBackupFactory]} {
    oo::define ::BlisketBackupFactory superclass ::JObject
} else {
oo::class create ::BlisketBackupFactory {
    superclass ::JObject
}
}

oo::define ::BlisketBackupFactory {
    method initDefaults_BlisketBackupFactory {} {
        my variable logUtil stringUtil commonStrings directory
        set logUtil {}
        set stringUtil {}
        set commonStrings {}
        set directory {}
    }
    method initFields_BlisketBackupFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset stringUtil [::StringUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset directory [::Directory::getInstance]
        return
    }

    constructor {} {
        my initDefaults_BlisketBackupFactory
        next
        my initFields_BlisketBackupFactory
    }
    
    

    method getFileBasicArrayList {pathString} {
        set path [::AbPath new $pathString [[my jget stringUtil] jget EMPTY_STRING]]
        set file [::AbFile::createAbFileFromAbPath $path]
        return [[my jget directory] search $file true]
    }
    
    method backup {args} {
        if {[llength $args] == 0} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] "backup()"
            set stringBuffer [::StringMaker new]
            $stringBuffer append [::URLGLOBALS::getWebappPath]
            $stringBuffer append [[::PATH_GLOBALS::getInstance] jget BACKUP_PATH]
            set backupPath [jstr $stringBuffer]
            set path [::AbPath new $backupPath [[my jget stringUtil] jget EMPTY_STRING]]
            set fileBasicArrayList [my getFileBasicArrayList $backupPath]
            my backup $fileBasicArrayList [string cat [$path toFileSystemString] "backup.zip"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "backup()" $e
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args fileBasicArrayList zipFile
        my variable logUtil
        try {
            set stringBuffer [::StringMaker new]
            $stringBuffer delete 0 [$stringBuffer length]
            $stringBuffer append "ZipFile: "
            $stringBuffer append $zipFile
            $stringBuffer append " BasicArrayList: "
            $stringBuffer appendint [$fileBasicArrayList size]
            ::PreLogUtil::put [string cat "Creating Backup Zip File: " [jstr $stringBuffer]] [self] "backup()"
            [::ZipFileUtil::getInstance] create $zipFile $fileBasicArrayList
            $logUtil putF "Created Backup Zip File" [self] "backup()"
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "backup()" $e
        }
            return
        }
        return [next {*}$args]
    }
    

    method backupViews {} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] "backupViews()"
            set stringBuffer [::StringMaker new]
            $stringBuffer append [::URLGLOBALS::getWebappPath]
            $stringBuffer append [[::PATH_GLOBALS::getInstance] jget BACKUP_PATH]
            set backupPath [jstr $stringBuffer]
            set path [::AbPath new $backupPath [[my jget stringUtil] jget EMPTY_STRING]]
            set fileBasicArrayList [::BasicArrayListD new]
            set storeFrontsEntity [[::StoreFrontsEntityFactory::getInstance] getStoreFrontsEntityInstance]
            set storeFrontNamesBasicArrayList [$storeFrontsEntity getStoreFrontNames]
            set size [$storeFrontNamesBasicArrayList size]
            set nextStore {}
            set viewsPath {}
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set nextStore [$storeFrontNamesBasicArrayList get $index]
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append [::URLGLOBALS::getWebappPath]
                $stringBuffer append [[::PATH_GLOBALS::getInstance] jget VIEWS_PATH]
                $stringBuffer append $nextStore
                set viewsPath [jstr $stringBuffer]
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append "Backup Store Views: "
                $stringBuffer append $nextStore
                $stringBuffer append " from: "
                $stringBuffer append $viewsPath
                ::PreLogUtil::put [jstr $stringBuffer] [self] "backupViews()"
                $fileBasicArrayList addAllList [my getFileBasicArrayList $viewsPath]
            }
            my backup $fileBasicArrayList [string cat [$path toFileSystemString] "backupViews.zip"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "backupViews()" $e
        }
    }
    

    method backupResources {} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] "backupResources()"
            set stringBuffer [::StringMaker new]
            $stringBuffer append [::URLGLOBALS::getWebappPath]
            $stringBuffer append [[::PATH_GLOBALS::getInstance] jget BACKUP_PATH]
            set backupPath [jstr $stringBuffer]
            set path [::AbPath new $backupPath [[my jget stringUtil] jget EMPTY_STRING]]
            set fileBasicArrayList [::BasicArrayListD new]
            set storeFrontsEntity [[::StoreFrontsEntityFactory::getInstance] getStoreFrontsEntityInstance]
            set storeFrontNamesBasicArrayList [$storeFrontsEntity getStoreFrontNames]
            set size [$storeFrontNamesBasicArrayList size]
            set nextStore {}
            set storeFrontInterface {}
            set resourcesPath {}
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set nextStore [$storeFrontNamesBasicArrayList get $index]
                set storeFrontInterface [$storeFrontsEntity getStoreFrontInterface $nextStore]
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append [::URLGLOBALS::getWebappPath]
                $stringBuffer append [$storeFrontInterface getCurrentHostNamePath]
                $stringBuffer append [$storeFrontInterface getCategoryPath]
                set resourcesPath [jstr $stringBuffer]
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append "Backup Store Resrouces: "
                $stringBuffer append $nextStore
                $stringBuffer append " from: "
                $stringBuffer append $resourcesPath
                ::PreLogUtil::put [jstr $stringBuffer] [self] "backupResources()"
                $fileBasicArrayList addAllList [my getFileBasicArrayList $resourcesPath]
            }
            my backup $fileBasicArrayList [string cat [$path toFileSystemString] "backupResources.zip"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "backupResources()" $e
        }
    }
    

    method backupJsps {} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] "backupJsps()"
            set stringBuffer [::StringMaker new]
            $stringBuffer append [::URLGLOBALS::getWebappPath]
            $stringBuffer append [[::PATH_GLOBALS::getInstance] jget BACKUP_PATH]
            set backupPath [jstr $stringBuffer]
            set path [::AbPath new $backupPath [[my jget stringUtil] jget EMPTY_STRING]]
            set fileBasicArrayList [::BasicArrayListD new]
            set storeFrontsEntity [[::StoreFrontsEntityFactory::getInstance] getStoreFrontsEntityInstance]
            set storeFrontNamesBasicArrayList [$storeFrontsEntity getStoreFrontNames]
            set size [$storeFrontNamesBasicArrayList size]
            set nextStore {}
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set nextStore [$storeFrontNamesBasicArrayList get $index]
                ::PreLogUtil::put [string cat "Backup Store Jsps: " $nextStore] [self] "backupJsps()"
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append [::URLGLOBALS::getWebappPath]
                $stringBuffer append $nextStore
                $fileBasicArrayList addAllList [my getFileBasicArrayList [jstr $stringBuffer]]
            }
            my backup $fileBasicArrayList [string cat [$path toFileSystemString] "backupJsps.zip"]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "backupJsps()" $e
        }
    }
    
}
jregisterclass {org.allbinary.business.backup.BlisketBackupFactory} ::BlisketBackupFactory

namespace eval ::BlisketBackupFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BlisketBackupFactory new]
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
        return [::BlisketBackupFactory::staticGet_instance]
    }
}


