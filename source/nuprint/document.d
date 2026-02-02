/**
    NuPrint Document
    
    Copyright:
        Copyright © 2026, Kitsunebi Games
        Copyright © 2018-2026, Guillaume Piolat
    
    License:    $(LINK2 http://www.boost.org/LICENSE_1_0.txt, Boost License 1.0)
    Authors:
        Luna Nielsen
*/
module nuprint.document;
import nuprint.image;
import nuprint.math;
import numem;

public import inmath.linalg : vec2, rect;
public import nulib.io.stream : Stream;

/**
    A writable document.
*/
abstract class NpDocument : NuRefCounted {
public:
@nogc:

    /**
        Width of a page in the document in points.
    */
    abstract @property float pageWidth();

    /**
        Width of a page in the document in pixels.
    */
    final @property float pageWidthPx() => pageWidth.toPX;

    /**
        Width of a page in the document in millimeters.
    */
    final @property float pageWidthMm() => pageWidth.toMM;
    
    /**
        Height of a page in the document in points.
    */
    abstract @property float pageHeight();

    /**
        Height of a page in the document in pixels.
    */
    final @property float pageHeightPx() => pageHeight.toPX;

    /**
        Height of a page in the document in millimeters.
    */
    final @property float pageHeightMm() => pageHeight.toMM;

    /**
        Points-per-centimeter.
    */
    abstract @property float ppcm();

    /**
        Points-per-inch.
    */
    final @property float ppi() => ppcm.toPPI;

    /**
        A slice of pages within the document.
    */
    abstract @property NpPage[] pages();

    /**
        Adds a new page to the document.

        Returns:
            A new page, appended to the end of the document.
    */
    abstract NpPage addPage();

    /**
        Writes the document to a given stream.

        Params:
            stream = The stream to write to, must be writable.
    */
    abstract void write(Stream stream);
}

/**
    A page within a document.
*/
abstract class NpPage : NuRefCounted {
private:
@nogc:
    NpDocument parent_;

protected:
    this(NpDocument parent) {
        this.parent_ = parent;
    }

public:

    /**
        The parent document this page belongs to.
    */
    final @property NpDocument parent() => parent_;

    /**
        The current scale.
    */
    abstract @property vec2 scale();
    abstract @property void scale(vec2 value);

    /**
        The current translation.
    */
    abstract @property vec2 translation();
    abstract @property void translation(vec2 value);

    /**
        The current rotation.
    */
    abstract @property float rotation();
    abstract @property void rotation(vec2 value);

    /**
        Pushes the current transform state to the state stack.
    */
    abstract void save();

    /**
        Restore previous state from the state stack.
    */
    abstract void restore();

    /**
        Draws the given image at the given position at its
        default resolution.

        Params:
            image = The image to draw.
            at =    The coordinates at which to draw the image.
    */
    abstract void draw(NpImage image, vec2 at);

    /**
        Draws the given image to fit the given rectangle area.

        Params:
            image = The image to draw.
            at =    A rectangle describing the area at which to draw the image.
    */
    abstract void draw(NpImage image, rect at);
}