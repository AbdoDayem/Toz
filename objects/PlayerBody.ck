// Copied and Modified from Chodash Example Code
public class PlayerBody extends GravityBody 
{
    int landed;
    fun @construct(GGen ggen)
    {
        ggen @=> this.ggen; 
        @(1, 0.97, 1) => size;
    }

    fun void land(GravityCollision _)
    {
        1 => landed;
        _.collider $ SoundGravityBlock @=> SoundGravityBlock block;
        if (block.soundBlock != 0)
        {
            block.playSound();
        }
    }

    fun void leave()
    {
        0 => landed;
    }

    fun void enter(GravityCollider trigger) 
    {

    }
}
