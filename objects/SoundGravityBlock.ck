// Copied and Modified from Chodash Example Code
// This is just a gravity block that plays a clip when u land on it
public class SoundGravityBlock extends GravityBlock
{
    SndBuf snd;
    snd => Gain gain => dac;
    snd.samples() => snd.pos;
    0.3 => gain.gain;
    int soundBlock;

    fun @construct(GGen ggen, vec2 size)
    {
        ggen @=> this.ggen; 
        size => this.size;
    }

    fun setSound(string path)
    {
        snd.read(path);
        snd => gain;
        1 => soundBlock;
        snd.samples() => snd.pos;
    }

    fun playSound()
    {
        if (snd != null)
        {
            0 => snd.pos;
        }
    }
}
