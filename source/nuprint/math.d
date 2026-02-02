/**
    NuPrint math utilities
    
    Copyright:
        Copyright © 2026, Kitsunebi Games
        Copyright © 2018-2026, Guillaume Piolat
    
    License:    $(LINK2 http://www.boost.org/LICENSE_1_0.txt, Boost License 1.0)
    Authors:
        Luna Nielsen
*/
module nuprint.math;
import nulib.math;

/**
    Converts PostScript Points to millimeters.

    Params:
        pt = The pt value to convert.
    
    Returns:
        The millimeter equivalent of the given value.
*/
float toMM(float pt) @nogc pure {
    return pt * 0.35277777778f;
}

/**
    Converts millimeters to PostScript Points.

    Params:
        mm = The millimeter value to convert.
    
    Returns:
        The point equivalent of the given value.
*/
float toPT(float mm) @nogc pure {
    return mm * 2.83464567f;
}

/**
    Converts a PostScript Point to Pixels.

    Params:
        pt = The pt value to convert.
    
    Returns:
        The pixel equivalent of the given value.
*/
float toPX(float pt) @nogc pure {
    return pt * 1.3333333333;
}

/**
    Converts ppcm value to its equivalent ppi value.

    Params:
        ppcm = A ppcm value.

    Returns:
        The ppi equivalent of the given value.
*/
float toPPI(float ppcm) @nogc pure {
    return ppcm * 2.54f;
}

/**
    Converts ppi value to its equivalent ppcm value.

    Params:
        ppi = A ppi value.

    Returns:
        The ppcm equivalent of the given value.
*/
float toPPCM(float ppi) @nogc pure {
    return ppi * 0.393700787f;
}