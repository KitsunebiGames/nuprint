/**
    NuPrint PDF capabilities
    
    Copyright:
        Copyright © 2026, Kitsunebi Games
        Copyright © 2018-2026, Guillaume Piolat
    
    License:    $(LINK2 http://www.boost.org/LICENSE_1_0.txt, Boost License 1.0)
    Authors:
        Luna Nielsen
*/
module nuprint.pdf;
import nuprint.document;
import numem;

/**
    A PDF Document.
*/
class PDFDocument : NpDocument {
private:
@nogc:
    float pageWidth_;
    float pageHeight_;
    float ppcm_;

public:

    /**
        Creates a new PDF document.

        Params:
            width =     The width of the document in PostScript Points.
            height =    The height of the document in PostScript Points.
    */
    this(float width, float height) {
        this.pageWidth_ = width;
        this.pageHeight_ = height;
    }

    /**
        Width of a page in the document in points.
    */
    override @property float pageWidth() => pageWidth_;
    
    /**
        Height of a page in the document in points.
    */
    override @property float pageHeight() => pageHeight_;

    /**
        Points-per-centimeter.
    */
    override @property float ppcm() => 28.35f;

    /**
        Writes the document to a given stream.

        Params:
            stream = The stream to write to, must be writable.
    */
    override void write(Stream stream) {
        
    }
}