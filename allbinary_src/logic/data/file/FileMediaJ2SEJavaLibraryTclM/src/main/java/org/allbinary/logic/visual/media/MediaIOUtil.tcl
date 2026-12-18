# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

if {[info object isa class ::MediaIOUtil]} {
    oo::define ::MediaIOUtil superclass ::JObject
} else {
oo::class create ::MediaIOUtil {
    superclass ::JObject
}
}

oo::define ::MediaIOUtil {
    method initDefaults_MediaIOUtil {} {
    }
    method initFields_MediaIOUtil {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method getReaderFormatNames {} {
        return [::ImageIO::getReaderFormatNames]
    }
    

    method getWriterFormatNames {} {
        return [::ImageIO::getWriterFormatNames]
    }
}
jregisterclass {org.allbinary.logic.visual.media.MediaIOUtil} ::MediaIOUtil

namespace eval ::MediaIOUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::MediaIOUtil new]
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
        return [::MediaIOUtil::staticGet_instance]
    }
}


