/**
    NuPrint Image Abstraction
    
    Copyright:
        Copyright © 2026, Kitsunebi Games
        Copyright © 2018-2026, Guillaume Piolat
    
    License:    $(LINK2 http://www.boost.org/LICENSE_1_0.txt, Boost License 1.0)
    Authors:
        Luna Nielsen
*/
module nuprint.image;
import nuprint.math;
import numem;

/**
    An image that can be encoded into documents.
*/
final class NpImage : NuRefCounted {
private:
@nogc:
    uint width_;
    uint height_;
    float ppi_;
    immutable(ubyte)[] data_;
    string mime_;
    string uri_;

    string createDataURI(inout(ubyte)[] data) {
        if (string b64data = base64(data)) {

            import nulib.string : nstring;
            nstring result = nstring("data:", mime_, ";charset=utf-8;base64,", b64data);
            nu_freea(b64data);
            return result.take();
        }
        return null;
    }

    string base64(inout(ubyte)[] data) {
        static immutable char[] alphanum = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
        static size_t base64len(inout(ubyte)[] data) {
            return ((4 * data.length / 3) + 3) & ~3;
        }
        enum m1 = 63 << 18;
        enum m2 = 63 << 12;
        enum m3 = 63 << 6;

        char[] result = nu_malloca!char(base64len(data));
        size_t l = data.length;
        size_t d = 0;
        size_t a = 0;
        size_t i = 0;
        while(l > 2) {
            d = data[a++] << 16 | data[a++] << 8 | data[a++];
            result[i++] = alphanum[(d & m1) >> 18];
            result[i++] = alphanum[(d & m2) >> 12];
            result[i++] = alphanum[(d & m3) >> 6];
            l -= 3;
        }
        
        if (l == 2) {
            d = data[a++] << 16 | data[a++] << 8;
            result[i++] = alphanum[(d & m1) >> 18];
            result[i++] = alphanum[(d & m2) >> 12];
            result[i++] = alphanum[(d & m3) >> 6];
            result[i++] = '=';
        } else if (l == 1) {
            d = data[a++] << 16;
            result[i++] = alphanum[(d & m1) >> 18];
            result[i++] = alphanum[(d & m2) >> 12];
            result[i++] = '=';
            result[i++] = '=';
        }
        return cast(string)result;
    }

public:

    /**
        Width of the image in pixels.
    */
    @property uint widthPx() => width_;

    /**
        Width of the image in points.
    */
    @property float width() => cast(float)width_ * 0.75f;

    /**
        Height of the image in pixels.
    */
    @property uint heightPx() => height_;

    /**
        Height of the image in points.
    */
    @property float height() => cast(float)height_ * 0.75;

    /**
        The image's native PPI
    */
    @property float ppi() => ppi_;

    /**
        The image's native PPCM
    */
    @property float ppcm() => ppi_.toPPCM;

    /**
        The mimetype of the image.
    */
    @property string mimetype() => mime_;

    /**
        The raw binary data of the image.
    */
    @property immutable(ubyte)[] data() => data_;

    /**
        The URI-encoded equivalent of the data.
    */
    @property string dataURI() => uri_;

    /// Destructor
    ~this() {
        nu_freea(data_);
        nu_freea(uri_);
    }

    /**
        Constructs a new image from given data.

        Params:
            data =  PNG or JPEG encoded image data.
    */
    this(const(ubyte)[] data) {
        import gamut : ImageFormat, Image, GAMUT_UNKNOWN_RESOLUTION, LOAD_NO_PIXELS;

        // Ensure the format is supported.
        ImageFormat fmt = Image.identifyFormatFromMemory(data);
        uint fmtMask = (fmt & ImageFormat.PNG) | (fmt & ImageFormat.JPEG);
        enforce(fmtMask != 0, "Unsupported image format");

        // Load image
        Image img;
        img.loadFromMemory(data, LOAD_NO_PIXELS);
        if (img.isError)
            fmt = ImageFormat.init;

        // Get data from image.
        switch(fmt) {
            case ImageFormat.PNG:
                this.width_ = img.width;
                this.height_ = img.height;
                this.mime_ = "image/png";
                this.ppi_ = img.dotsPerInchY == GAMUT_UNKNOWN_RESOLUTION ? 1.0 : img.dotsPerInchY;
                this.data_ = data.nu_idup;
                this.uri_ = createDataURI(data_);
                break;

            case ImageFormat.JPEG:
                this.width_ = img.width;
                this.height_ = img.height;
                this.mime_ = "image/jpeg";
                this.ppi_ = img.dotsPerInchY == GAMUT_UNKNOWN_RESOLUTION ? 1.0 : img.dotsPerInchY;
                this.data_ = data.nu_idup;
                this.uri_ = createDataURI(data_);
                break;

            default:
                throw nogc_new!NuException("Failed to decode image!");
        }
    }
}