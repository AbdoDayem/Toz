// GGen that lets me create text with multiple fonts
// ------------------------------------------------------------------- //
public class PolyFont extends GGen
{
    GText chars[0];     // Characters in String
    string fonts[52];   // Fonts Paths
    0.6 => float space; // Space Between Chars
    200  => int wrap;    // Chars per line

    // Constructor
    // I named the font files a.ttf, b.ttf, etc so its easy.
    fun @construct()
    {
        "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ" => string letters;
        for (0 => int i; i < 26; i++)
        {
            // all fonts
            "fonts/" + letters.substring(i, 1) + ".ttf" => fonts[i];
        }
    }

    // Sets Text
    // tex  : Text to set to
    // lang : language selector
    //          0   :   English
    //          1   :   'A' Language
    //          2   :   'O' Language 
    //          3   :   Mixed Language
    fun void text(string tex, int lang)
    {
        // Remove Current Text
        for (0 => int i; i < chars.size(); i++) chars[i] --< this;
        chars.clear();

        0 => int word;

        for (0 => int i; i < tex.length(); i++)
        {
            // ASCII Shenanigans
            tex.charAt(i) => int c;
            Math.random2(0, 25) => int rand;

            // NOTE: space = 32
            if (c == 32) word++;
            lang => int l;
            if (lang == 3) 1 + (word % 2) => l;

            // NOTE: a = 97, z = 122, A = 65, Z = 90
            // Lower Case
            if (c >= 97 && c <= 122)
            {
                GText char;
                if (!l) char.text(tex.substring(i, 1));
                else if (l == 1) char.text("a");
                else if (l == 2) char.text("o");
                char.font(fonts[rand]);
                char.posX((i % wrap) * space);
                char.posY(-(i / wrap) $ int);
                char --> this;
                chars << char;
            } 
            // Upper Case
            else if (c >= 65 && c <= 90)
            {
                GText char;
                if (!l) char.text(tex.substring(i, 1));
                else if (l == 1) char.text("A");
                else if (l == 2) char.text("O");
                char.font(fonts[rand]);
                char.posX((i % wrap) * space);
                char.posY(-(i / wrap) $ int);
                char --> this;
                chars << char;
            }
            // Other Chars
            else
            {
                GText char;
                char.font(fonts[rand]);
                char.text(tex.substring(i, 1));
                char.posX((i % wrap) * space);
                char.posY(-(i / wrap) $ int);
                char --> this;
                chars << char;
            }
        }
    }

    // Overwritten color function
    fun void color(vec3 color)
    {
        for (GText ch : chars) ch.color(color);
    }
}