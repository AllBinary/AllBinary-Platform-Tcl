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
# package org.allbinary.business.init

if {[info object isa class ::WeblisketFinder]} {
    oo::define ::WeblisketFinder superclass ::JObject
} else {
oo::class create ::WeblisketFinder {
    superclass ::JObject
}
}

oo::define ::WeblisketFinder {
    method initDefaults_WeblisketFinder {} {
        my variable logUtil commonStrings subDirectory
        set logUtil {}
        set commonStrings {}
        set subDirectory {}
    }
    method initFields_WeblisketFinder {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset subDirectory [::SubDirectory::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_WeblisketFinder
        next
        my initFields_WeblisketFinder
    }
    

    method findAll {path} {
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] "findAll"
            return [[my jget subDirectory] search [::WeblisketFinder::staticGet_KEY] [::AbFile::createAbFile $path]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "findAll" $e
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] [self] "findAll" $e
            }
            return {}
        }
    }
    

    method getInstallationPath {file} {
        try {
            set filePath [$file getPath]
            set end [jstringfind $filePath [::WeblisketFinder::staticGet_KEY] first]
            if {[expr {$end < 0}]} {
                return {}
            }
            return [jsubstring $filePath 0 $end]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "getInstallationPath" $e
            }
            return {}
        }
    }
    
}
jregisterclass {org.allbinary.business.init.WeblisketFinder} ::WeblisketFinder

namespace eval ::WeblisketFinder {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::WeblisketFinder new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    variable KEYValue {}
    variable KEYSet 0
    proc staticGet_KEY {} {
        variable KEYValue
        variable KEYSet
        if {!$KEYSet} {
            set KEYSet 1
            set KEYValue "installerdata.dat"
        }
        return $KEYValue
    }
    proc staticSet_KEY {value} {
        variable KEYValue
        variable KEYSet
        set KEYSet 1
        set KEYValue $value
    }
    proc getInstance {} {
        return [::WeblisketFinder::staticGet_instance]
    }
    proc main {args} {
        set stringUtil [::StringUtil::getInstance]
        set vector [[::WeblisketFinder::getInstance] findAll [$stringUtil jget EMPTY_STRING]]
        puts [jstr [$vector size]]
    }
}


