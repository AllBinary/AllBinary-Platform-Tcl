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
# package org.allbinary.business.init.db
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DbConnectionInfo}

if {[info object isa class ::DbInitInfo]} {
    oo::define ::DbInitInfo superclass ::DbConnectionInfo
} else {
oo::class create ::DbInitInfo {
    superclass ::DbConnectionInfo
}
}

oo::define ::DbInitInfo {
    method initDefaults_DbInitInfo {} {
        my variable commonStrings directory httpData GET_URL PACKAGE initFileName hasRead
        set commonStrings {}
        set directory {}
        set httpData {}
        set GET_URL {}
        set PACKAGE {}
        set initFileName {}
        set hasRead false
    }
    method initFields_DbInitInfo {} {
        my jset commonStrings [::CommonStrings::getInstance]
        my jset directory [::Directory::getInstance]
        my jset httpData [::HttpData::getInstance]
        my jset GET_URL "getUrl"
        my jset PACKAGE [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget DBINITPATH]
        
        my jset hasRead false
        return
    }
    
    constructor {initFileName read} {
        my initDefaults_DbInitInfo
        next
        my initFields_DbInitInfo
        my jset initFileName $initFileName
        if {$read} {
            my updateIfNeeded
        } else {
            my setHasRead true
        }
    }
    

    method getUrl {} {
        set url [my [jsupermethod [self class] getUrl]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADER]]} {
            ::PreLogUtil::put [string cat [[my jget httpData] jget URL_LABEL] $url] [self] [my jget GET_URL]
        }
        return $url
    }
    
    method write {args} {
        if {[llength $args] == 0} {
        my variable PACKAGE
        set PATH [::AbPath new [string cat [::URLGLOBALS::getWebappPath] $PACKAGE] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        [my jget directory] create $PATH
        set FILEABPATH [::AbPath new [string cat [::URLGLOBALS::getWebappPath] $PACKAGE] [my jget initFileName]]
        try {
            set newFile [::AbFile::createAbFileFromAbPath $FILEABPATH]
            $newFile createNewFile
            set dataOutputStream [[::DataOutputStreamFactory::getInstance] getInstanceForAbFile $newFile]
            try {
                set cryptedJdbcDriver [[[::WeakCrypt new 1] encrypt [my getJdbcDriver]] getBytes]
                set cryptedName [[[::WeakCrypt new 2] encrypt [my getName]] getBytes]
                set cryptedUserName [[[::WeakCrypt new 3] encrypt [my getUserName]] getBytes]
                set cryptedPassword [[[::WeakCrypt new 4] encrypt [my getPassword]] getBytes]
                set cryptedSchema [[[::WeakCrypt new 5] encrypt [my getSchema]] getBytes]
                set cryptedServer [[[::WeakCrypt new 6] encrypt [my getServer]] getBytes]
                set cryptedPort [[[::WeakCrypt new 7] encrypt [my getPort]] getBytes]
                $dataOutputStream writeUTF [::DatabaseEncoder::encode $cryptedJdbcDriver]
                $dataOutputStream writeUTF [::DatabaseEncoder::encode $cryptedName]
                $dataOutputStream writeUTF [::DatabaseEncoder::encode $cryptedUserName]
                $dataOutputStream writeUTF [::DatabaseEncoder::encode $cryptedPassword]
                $dataOutputStream writeUTF [::DatabaseEncoder::encode $cryptedSchema]
                $dataOutputStream writeUTF [::DatabaseEncoder::encode $cryptedServer]
                $dataOutputStream writeUTF [::DatabaseEncoder::encode $cryptedPort]
                my jset hasRead false
            } finally {
                [::StreamUtil::getInstance] close $dataOutputStream
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                ::PreLogUtil::putOE [string cat "Failed Write: " [jstr $FILEABPATH]] [self] "write" $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method load {} {
        my variable commonStrings
        set FILEABPATH [::AbPath new [string cat [::URLGLOBALS::getWebappPath] [my jget PACKAGE]] [my jget initFileName]]
        try {
            set file [::AbFile::createAbFileFromAbPath $FILEABPATH]
            if {[$file isFile]} {
                set iFile [::AbFileInputStream::createFromAbFile $file]
                set iData [::AbDataInputStream new $iFile]
                try {
                    set decryptedJdbcDriver [jstringfrom [::DatabaseEncoder::decode [$iData readUTF]]]
                    set decryptedName [jstringfrom [::DatabaseEncoder::decode [$iData readUTF]]]
                    set decryptedUserName [jstringfrom [::DatabaseEncoder::decode [$iData readUTF]]]
                    set decryptedPassword [jstringfrom [::DatabaseEncoder::decode [$iData readUTF]]]
                    set decryptedSchema [jstringfrom [::DatabaseEncoder::decode [$iData readUTF]]]
                    set decryptedServer [jstringfrom [::DatabaseEncoder::decode [$iData readUTF]]]
                    set decryptedPort [jstringfrom [::DatabaseEncoder::decode [$iData readUTF]]]
                    my setJdbcDriver [[::WeakCrypt new 1] decrypt $decryptedJdbcDriver]
                    my setName [[::WeakCrypt new 2] decrypt $decryptedName]
                    my setUserName [[::WeakCrypt new 3] decrypt $decryptedUserName]
                    my setPassword [[::WeakCrypt new 4] decrypt $decryptedPassword]
                    my setSchema [[::WeakCrypt new 5] decrypt $decryptedSchema]
                    my setServer [[::WeakCrypt new 6] decrypt $decryptedServer]
                    my setPort [[::WeakCrypt new 7] decrypt $decryptedPort]
                    set stringUtil [::StringUtil::getInstance]
                } finally {
                    [::StreamUtil::getInstance] close $iData
                }
            } else {
                my jset hasRead false
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADER]]} {
                    ::PreLogUtil::put [string cat "Not a File - Failed Loading: " [jstr $FILEABPATH]] [self] [$commonStrings jget LOAD]
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                ::PreLogUtil::putOE [string cat "Failed Loading: " [jstr $FILEABPATH]] [self] [$commonStrings jget LOAD] $e
            }
        }
    }
    

    method setHasRead {value} {
        my jset hasRead $value
    }
    

    method updateIfNeeded {} {
        my variable hasRead
        try {
            if {[expr {!$hasRead}]} {
                my jset hasRead true
                my load
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                ::PreLogUtil::putOE [[my jget commonStrings] jget EXCEPTION] [self] "updateIfNeeded" $e
            }
        }
    }
    

    method getName {} {
        my updateIfNeeded
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADER]]} {
            ::PreLogUtil::put [string cat "Name: " [my [jsupermethod [self class] getName]]] [self] "getName"
        }
        return [my [jsupermethod [self class] getName]]
    }
    

    method getUserName {} {
        my updateIfNeeded
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADER]]} {
            ::PreLogUtil::put [string cat "Name: " [jstr [my [jsupermethod [self class] getUserName]]]] [self] "getUserName"
        }
        return [my [jsupermethod [self class] getUserName]]
    }
    

    method getPassword {} {
        my updateIfNeeded
        return [my [jsupermethod [self class] getPassword]]
    }
    
    method getSchema {args} {
        if {[llength $args] == 0} {
        my updateIfNeeded
        return [my [jsupermethod [self class] getSchema]]
            return
        }
        return [next {*}$args]
    }
    

    method getServer {} {
        my updateIfNeeded
        return [my [jsupermethod [self class] getServer]]
    }
    

    method getPort {} {
        my updateIfNeeded
        return [my [jsupermethod [self class] getPort]]
    }
}
jregisterclass {org.allbinary.business.init.db.DbInitInfo} ::DbInitInfo

namespace eval ::DbInitInfo {
}


