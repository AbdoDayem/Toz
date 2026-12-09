//-------------------------------------
//settings
//-------------------------------------

1024 => int WINDOW_SIZE;

// various waveform y-positions
-2.5 => float WAVEFORM_Y;
-2.52 => float WAVEFORM_Y2;
-2.54 => float WAVEFORM_Y3;
-2.56 => float WAVEFORM_Y4;

// narrower waveform for shape, changed from being based on display
2 => float WAVEFORM_WIDTH;

// controls flame height and responsiveness
2 => float WAVEFORM_MAX_HEIGHT;
5.0 => float WAVEFORM_SENSITIVITY;

// waterfall now represents smoke moving vertically
-2.5 => float SMOKE_BOTTOM;
4 => float SMOKE_TOP;

// width and vertical size of each spectrum
1 => float SPECTRUM_WIDTH;
-.65 => float SPECTRUM_BOTTOM;
.5 => float SPECTRUM_TOP;

// curves frequency-bin spacing
2.0 => float SPECTRUM_FOCUS;

// increased from original 64 for denser smoke
128 => int WATERFALL_DEPTH;



//-------------------------------------
//window
//-------------------------------------

GWindow.title( "Audio Fire" );
GWindow.fullscreen();
GG.scene().camera().posZ(8.0);

//-------------------------------------
//wood gen
//-------------------------------------

GCylinder wood --> GG.scene();

wood.color(@(0.45, 0.25, 0.10));

wood.posX(0);
wood.posY(-2.65);
wood.posZ(0.6);

wood.scaX(0.5);
wood.scaY(2.5);
wood.scaZ(0.5);
wood.rot(@(0, 0, -58));

GCylinder wood2 --> GG.scene();

wood2.color(@(0.45, 0.25, 0.10));

wood2.posX(0);
wood2.posY(-2.6);
wood2.posZ(0.8);

wood2.scaX(0.5);
wood2.scaY(2.5);
wood2.scaZ(0.5);
wood2.rot(@(0, 0, 58));

//-------------------------------------
//stone gen
//-------------------------------------

fun void makeStones(float x, float y, float z)
{
    GSphere stone --> GG.scene();

    stone.color(Color.GRAY);

    stone.posX(x);
    stone.posY(y);
    stone.posZ(z);

    stone.scaX(0.5);
    stone.scaY(0.5);
    stone.scaZ(0.5);
}
spork ~ makeStones(1.2, -2.57, 1.0);
spork ~ makeStones(-1.2, -2.57, 1.0);
spork ~ makeStones(1.0, -2.58, 1.1);
spork ~ makeStones(-1.0, -2.58, 1.1);
spork ~ makeStones(0.8, -2.58, 1.2);
spork ~ makeStones(-0.8, -2.58, 1.2);
spork ~ makeStones(0.6, -2.59, 1.3);
spork ~ makeStones(-0.6, -2.59, 1.3);
spork ~ makeStones(0.4, -2.59, 1.4);
spork ~ makeStones(-0.4, -2.59, 1.4);
spork ~ makeStones(0.2, -2.6, 1.5);
spork ~ makeStones(-0.2, -2.6, 1.5);
spork ~ makeStones(0, -2.6, 1.5);

//-------------------------------------
//waveform render
//-------------------------------------

//COULDN'T GET TO WORK
// fun GLines createWaveform(float w, float y, float z, vec3 color)
// {
//     GLines waveform --> GG.scene();

//     // thicker and red for fire
//     waveform.width(w);
//     waveform.color(color);

//     // move waveform to bottom
//     waveform.posY(y);

//     // move fire toward camera so it covers smoke
//     waveform.posZ(z);

//     return waveform;
// }

// createWaveform(0.05, -2.5, 0.5, Color.RED) @=> GLines waveform;

GLines waveform --> GG.scene();

// thickness and color
waveform.width(.05);
waveform.color(Color.RED);

// waveform y position established above
waveform.posY( WAVEFORM_Y );

// Z position (move toward camera)
waveform.posZ(.5);

GLines waveform2 --> GG.scene();

waveform2.width(.05);
waveform2.color(Color.ORANGE);

waveform2.posY( WAVEFORM_Y2 );

waveform2.posZ(.6);

GLines waveform3 --> GG.scene();

waveform3.width(.05);
waveform3.color(Color.YELLOW);

waveform3.posY( WAVEFORM_Y3 );

waveform3.posZ(.9);

GLines waveform4 --> GG.scene();

waveform4.width(.03);
waveform4.color(Color.ORANGE);

waveform4.posY( WAVEFORM_Y4 );

waveform4.posZ(1.0);

//-------------------------------------
//audio input
//-------------------------------------

adc => Gain input;
input => Flip accum => blackhole;
input => PoleZero dcbloke => FFT fft => blackhole;
.95 => dcbloke.blockZero;
WINDOW_SIZE => accum.size;
Windowing.hann(WINDOW_SIZE) => fft.window;
WINDOW_SIZE*2 => fft.size;
Windowing.hann(WINDOW_SIZE) @=> float window[];


//-------------------------------------
//graphics data
//-------------------------------------

// sample array
float samples[0];
// FFT response
complex response[0];

// separate array for waveform
vec2 waveformPositions[WINDOW_SIZE];

// mirrored FFT, two arrays
vec2 leftSpectrumPositions[WINDOW_SIZE];
vec2 rightSpectrumPositions[WINDOW_SIZE];


//-------------------------------------
//waterfall
//-------------------------------------

// each history position contains two mirrored GLines.
class Waterfall extends GGen
{
    // waterfall playhead
    0 => int playhead;

    GLines leftWfl[WATERFALL_DEPTH];
    GLines rightWfl[WATERFALL_DEPTH];

    // color grey
    @(.6, .6, .6) => vec3 color;

    // initialize mirrored halves
    for( int i; i < WATERFALL_DEPTH; i++ )
    {
        leftWfl[i] --> this;
        leftWfl[i].width(.01);
        leftWfl[i].color( color );

        rightWfl[i] --> this;
        rightWfl[i].width(.01);
        rightWfl[i].color( color );
    }

    // mirrored smoke left and right arrays.
    fun void latest( vec2 left[], vec2 right[] )
    {
        left => leftWfl[playhead].positions;
        right => rightWfl[playhead].positions;

        // advance playhead
        playhead++;
        // wrap it
        WATERFALL_DEPTH %=> playhead;
    }

    fun void update( float dt )
    {
        // position
        playhead => int pos;

        for( int i; i < WATERFALL_DEPTH; i++ )
        {
            pos--; if( pos < 0 ) WATERFALL_DEPTH-1 => pos;

            Math.remap(
                i, 0, WATERFALL_DEPTH-1,
                SMOKE_BOTTOM, SMOKE_TOP //smoke scale
            ) => float y;

            leftWfl[pos].posY( y );
            rightWfl[pos].posY( y );

            // set fade for both
            leftWfl[pos].color(
                color * Math.pow(1.0 - (i$float / WATERFALL_DEPTH), 4));
            rightWfl[pos].color(color * Math.pow(1.0 - (i$float / WATERFALL_DEPTH), 4));
        }
    }
}

Waterfall waterfall --> GG.scene();

//-------------------------------------
//KB Harm
//-------------------------------------

//Accidental Harmony Gen for KBListener
fun void playHarm()
{
    TriOsc osc => Envelope env => dac;
    0.005 => osc.gain;

    [52, 54, 55, 57, 59, 60, 62, 64] @=> int e_minor[];

    Math.random2(0, e_minor.size() - 1) => int randomArray;

    Std.mtof(e_minor[randomArray]) => osc.freq;

    env.keyOn();
    500::ms => now;

    env.keyOff();
    200::ms => now;

}

//-------------------------------------
//KB Melody
//-------------------------------------

fun void playMelody()
{
    SinOsc sin => Envelope env2 => dac;
    0.03 => sin.gain;

    [76, 78, 79, 81, 83, 84, 86, 88] @=> int e_minor[];

    Math.random2(0, e_minor.size() - 1) => int randomArray;

    Std.mtof(e_minor[randomArray]) => sin.freq;

    env2.keyOn();
    500::ms => now;

    env2.keyOff();
    200::ms => now;
}

//-------------------------------------
//Star Twinkle
//-------------------------------------

fun void twinkle(FlatMaterial mat)
{
    Math.random2f(0.5, 1.5) => float pulseRate;

    while(true)
    {
        0.5 + 0.5 * Math.sin((now/second) * pulseRate) => float brightness; //sine oscillation for brightness

        mat.color(@(brightness, brightness, brightness)); //map to RGB

        GG.nextFrame() => now;
    }
}

//-------------------------------------
//KB Controls and Musical Statement
//-------------------------------------

fun void kbListener()
{
    //First SndBuf for Crackle
    SndBuf buf => dac;
    0.0 => buf.gain;

    //Second SndBuf for Music
    SndBuf buf2 => dac;
    0.0 => buf2.gain;

    //Music Load
    me.dir() + "musicEX.wav" => buf2.read;

    //So the amp values work
    adc => Flip micFlip =^ RMS rms => blackhole;
    1024 => micFlip.size;

    //White noise generator with LP filter
    Noise fire => LPF filter => Gain fireGain => dac;

    400 => filter.freq;
    0.0 => fireGain.gain;

    //Initial values for fire and crackle
    0 => int fireActive;
    0 => int crackleActive; //For FX, prevents sample from triggering when another is already playing
    
    while( true )
    {
        GG.nextFrame() => now;
        
        //Spacebar for FX
        if( UI.isKeyPressed(UI_Key.Space, false) )
        {
            1 => fireActive;
        }

        //M for Music Example
        if(UI.isKeyPressed(UI_Key.M, false))
        {
            0 => buf2.pos;
            0.3 => buf2.gain;
        }

        //P for Playing the Melody
        if(UI.isKeyPressed(UI_Key.P, false))
        {
            spork ~ playMelody();

            GCircle star --> GG.scene(); //Create star when P pressed
            
            FlatMaterial starMat(Color.WHITE);
            star.mat(starMat);

            0.1 => star.sca;

            Math.random2f(-8.0, 8.0) => star.posX;
            Math.random2f(-1.0, 5.0) => star.posY;
            Math.random2f(-8.0, -1.0) => star.posZ;

            spork ~ twinkle(starMat);
        }

        //FX and Harmony
        if(fireActive == 1)
        {
            rms.upchuck();
            rms.fval(0) => float amplitude;
            <<< "Mic amplitude:", amplitude >>>;
            0.1 => fireGain.gain;

            if(amplitude > 0.02 && crackleActive == 0) //Random generator for fire crackle FX
            {
                0 => buf.pos;
                0.05 => buf.gain;
                1 => crackleActive;

                Math.random2(1, 5) => int randomFX;

                if(randomFX == 1)
                {
                    "fireFX1.wav" => buf.read;
                }
                else if(randomFX == 2)
                {
                    "fireFX2.wav" => buf.read;
                }
                else if(randomFX == 3)
                {
                    "fireFX3.wav" => buf.read;
                }
                else if(randomFX == 4)
                {
                    "fireFX4.wav" => buf.read;
                }
                else
                {
                    "fireFX5.wav" => buf.read;
                }
            }
            if(crackleActive == 1 && buf.pos() >= buf.samples())
            {
                0.0 => buf.gain;
                0 => crackleActive;
            }
            if(amplitude > 0.02) //Happy accident harmony
            {
                spork ~ playHarm();
            }
            }
        }
    }
spork ~ kbListener();


//-------------------------------------
//waveform shape
//-------------------------------------

fun void map2waveform( float in[], vec2 out[] )
{
    if( in.size() != out.size() )
    {
        <<< "size mismatch in map2waveform()", "" >>>;
        return;
    }
    
    //mapping to xyz coordinate
    int i;

    for( auto s : in )
    {

        -WAVEFORM_WIDTH/2 + WAVEFORM_WIDTH/WINDOW_SIZE*i => out[i].x;

        //s*2 * window[i] => out[i].y;
        
        Math.fabs(s) => float amplitude; //folds negative samples upward for waveform

        i$float / (WINDOW_SIZE-1) => float normalizedPosition; //determine position across waveform from 0 to 1 

        Math.fabs(normalizedPosition - 0.5) * 2 => float distanceFromCenter;

        1.0 - distanceFromCenter => float centerWeight;

        amplitude * WAVEFORM_SENSITIVITY * centerWeight => float flameHeight; //scale microphone amplitude to apply flame shape

        Math.min(flameHeight, WAVEFORM_MAX_HEIGHT) => out[i].y; //prevent extreme input from producing tall flames
        i++;
    }
}

fun void map2spectrum(complex in[], vec2 left[], vec2 right[])
{
    Math.min(in.size(), left.size()) $ int => int binsToDraw;

    for( int i; i < binsToDraw; i++ )
    {
        // normalize FFT bin position from 0 to 1
        i$float / (binsToDraw-1) => float normalizedFrequency;

        // curve frequency spacing
        Math.pow(normalizedFrequency, SPECTRUM_FOCUS) => float curvedFrequency;

        // map frequency vertically in Y.
        Math.remap(curvedFrequency, 0, 1, SPECTRUM_BOTTOM, SPECTRUM_TOP) => float frequencyY;
        (in[i]$polar).mag => float magnitude;
        // preserve the sqrt magnitude compression from sndpeek, but use it to control WIDTH instead of HEIGHT.
        Math.sqrt(magnitude * 25) * SPECTRUM_WIDTH => float width;

        // mirror the same FFT magnitude around X = 0
        -width => left[i].x;
         width => right[i].x;

        // both sides have the same frequency
        frequencyY => left[i].y;
        frequencyY => right[i].y;
    }
    // Mirrored smoke sends two.
    waterfall.latest( left, right );
}

// do audio stuff
fun void doAudio()
{
    while( true )
    {
        // waveform
        accum.upchuck();
        accum.output( samples );

        // FFT
        fft.upchuck();
        fft.spectrum( response );

        // original: WINDOW_SIZE::samp/2.
        // /4 updates the analysis more frequently.
        WINDOW_SIZE::samp/4 => now;
    }
}
spork ~ doAudio();

// graphics render loop
while( true )
{
    if( samples.size() == waveformPositions.size() )
    {
        // waveform samples to fire shape
        map2waveform( samples, waveformPositions );

        // send positions to GLines
        waveform.positions( waveformPositions );
        waveform2.positions( waveformPositions);
        waveform3.positions( waveformPositions);
        waveform4.positions( waveformPositions);
    }


    if( response.size() > 0 )
    {
        // FFT to mirrored smoke shape
        map2spectrum(
            response,
            leftSpectrumPositions,
            rightSpectrumPositions
        );

        // original update() changed Z positions, now moves smoke upward in Y.
        waterfall.update( GG.dt() );
    }
    GG.nextFrame() => now;
}