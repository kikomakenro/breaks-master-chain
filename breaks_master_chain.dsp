import("stdfaust.lib");

// =========================================================================
// INTERFAZ VISUAL RACK DE MASTERING (RULETAS + FILAS + VUMETROS)
// =========================================================================

// --- MODULO 1: PRE & AUTO-KICK FREQUENCY SIDECHAIN ---
inGain   = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[0]1. PRE & KICK SC", hgroup("[0]PRE",
           hslider("[0]Trim[style:knob][unit:dB]", 0.0, -12.0, 12.0, 0.1)))) : ba.db2linear : si.smoo;
monoFreq = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[0]1. PRE & KICK SC", hgroup("[0]PRE",
           hslider("[1]Mono Bass[style:knob][unit:Hz][scale:log]", 110.0, 40.0, 160.0, 1.0))));
width    = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[0]1. PRE & KICK SC", hgroup("[0]PRE",
           hslider("[2]Width[style:knob][unit:%]", 105.0, 80.0, 150.0, 1.0)))) * 0.01 : si.smoo;

scDepth  = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[0]1. PRE & KICK SC", hgroup("[1]AUTO KICK SC",
           hslider("[0]Depth[style:knob][unit:dB]", 6.0, 0.0, 18.0, 0.1)))) : si.smoo;
scThresh = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[0]1. PRE & KICK SC", hgroup("[1]AUTO KICK SC",
           hslider("[1]Sens[style:knob][unit:dB]", 3.5, 1.0, 12.0, 0.1))));

scRel    = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[0]1. PRE & KICK SC", hgroup("[2]SC SHAPE",
           hslider("[0]Release[style:knob][unit:ms]", 90.0, 30.0, 250.0, 1.0)))) * 0.001;
scQ      = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[0]1. PRE & KICK SC", hgroup("[2]SC SHAPE",
           hslider("[1]Width Q[style:knob]", 4.5, 1.5, 10.0, 0.1)))) : si.smoo;

// --- MODULO 2: EQ QUIRURGICO (ESTILO PRO-Q) ---
eqLowFreq  = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[1]2. EQ PRO-Q", hgroup("[0]LOW SHELF",
             hslider("[0]Freq[style:knob][unit:Hz][scale:log]", 55.0, 35.0, 120.0, 1.0))));
eqLowGain  = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[1]2. EQ PRO-Q", hgroup("[0]LOW SHELF",
             hslider("[1]Gain[style:knob][unit:dB]", 0.0, -6.0, 6.0, 0.1)))) : si.smoo;

eqLMFreq   = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[1]2. EQ PRO-Q", hgroup("[1]LOW-MID",
             hslider("[0]Freq[style:knob][unit:Hz][scale:log]", 280.0, 150.0, 600.0, 1.0))));
eqLMGain   = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[1]2. EQ PRO-Q", hgroup("[1]LOW-MID",
             hslider("[1]Gain[style:knob][unit:dB]", 0.0, -6.0, 6.0, 0.1)))) : si.smoo;
eqLMQ      = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[1]2. EQ PRO-Q", hgroup("[1]LOW-MID",
             hslider("[2]Q[style:knob]", 1.8, 0.7, 6.0, 0.1))));

eqHMFreq   = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[1]2. EQ PRO-Q", hgroup("[2]HIGH-MID",
             hslider("[0]Freq[style:knob][unit:Hz][scale:log]", 2500.0, 1000.0, 6000.0, 10.0))));
eqHMGain   = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[1]2. EQ PRO-Q", hgroup("[2]HIGH-MID",
             hslider("[1]Gain[style:knob][unit:dB]", 0.0, -6.0, 6.0, 0.1)))) : si.smoo;
eqHMQ      = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[1]2. EQ PRO-Q", hgroup("[2]HIGH-MID",
             hslider("[2]Q[style:knob]", 1.5, 0.7, 6.0, 0.1))));

eqHighFreq = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[1]2. EQ PRO-Q", hgroup("[3]HIGH SHELF",
             hslider("[0]Freq[style:knob][unit:Hz][scale:log]", 10000.0, 6000.0, 16000.0, 50.0))));
eqHighGain = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[1]2. EQ PRO-Q", hgroup("[3]HIGH SHELF",
             hslider("[1]Gain[style:knob][unit:dB]", 0.0, -6.0, 6.0, 0.1)))) : si.smoo;

// --- MODULO 3: GLUE VCA & FAT PARALLEL ---
glueThresh = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[2]3. GLUE & FAT", hgroup("[0]GLUE VCA",
             hslider("[0]Thresh[style:knob][unit:dB]", -10.0, -24.0, 0.0, 0.5)))) : si.smoo;
glueAtt    = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[2]3. GLUE & FAT", hgroup("[0]GLUE VCA",
             hslider("[1]Attack[style:knob][unit:ms]", 20.0, 5.0, 50.0, 0.5)))) * 0.001;
glueRel    = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[2]3. GLUE & FAT", hgroup("[0]GLUE VCA",
             hslider("[2]Release[style:knob][unit:ms]", 75.0, 30.0, 250.0, 1.0)))) * 0.001;

glueSC     = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[2]3. GLUE & FAT", hgroup("[1]GLUE TONE",
             hslider("[0]SC HPF[style:knob][unit:Hz][scale:log]", 95.0, 20.0, 160.0, 1.0))));
glueMakeup = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[2]3. GLUE & FAT", hgroup("[1]GLUE TONE",
             hslider("[1]Makeup[style:knob][unit:dB]", 0.0, 0.0, 8.0, 0.1)))) : si.smoo;

fatAmount  = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[2]3. GLUE & FAT", hgroup("[2]PARALLEL",
             hslider("[0]Fatness[style:knob][unit:%]", 15.0, 0.0, 60.0, 1.0)))) * 0.01 : si.smoo;

// --- MODULO 4: MAXIMUS 3-BAND MASTER ---
maxLowCmp  = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[3]4. MAXIMUS", hgroup("[0]LOW <120Hz",
             hslider("[0]Comp[style:knob][unit:%]", 25.0, 0.0, 100.0, 1.0)))) * 0.01 : si.smoo;
maxLowGain = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[3]4. MAXIMUS", hgroup("[0]LOW <120Hz",
             hslider("[1]Gain[style:knob][unit:dB]", 0.0, -4.0, 4.0, 0.1)))) : ba.db2linear : si.smoo;

maxMidCmp  = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[3]4. MAXIMUS", hgroup("[1]MID 120-2.8k",
             hslider("[0]Comp[style:knob][unit:%]", 25.0, 0.0, 100.0, 1.0)))) * 0.01 : si.smoo;
maxMidGain = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[3]4. MAXIMUS", hgroup("[1]MID 120-2.8k",
             hslider("[1]Gain[style:knob][unit:dB]", 0.0, -4.0, 4.0, 0.1)))) : ba.db2linear : si.smoo;

maxHiCmp   = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[3]4. MAXIMUS", hgroup("[2]HIGH >2.8k",
             hslider("[0]Comp[style:knob][unit:%]", 20.0, 0.0, 100.0, 1.0)))) * 0.01 : si.smoo;
maxHiGain  = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[3]4. MAXIMUS", hgroup("[2]HIGH >2.8k",
             hslider("[1]Gain[style:knob][unit:dB]", 0.0, -4.0, 4.0, 0.1)))) : ba.db2linear : si.smoo;

maxSat     = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[3]4. MAXIMUS", hgroup("[3]COLOR",
             hslider("[0]Warmth[style:knob][unit:%]", 5.0, 0.0, 50.0, 1.0)))) * 0.01 : si.smoo;

// --- MODULO 5: WAVESHAPER, SOFT CLIPPER & LIMITER ---
wsDrive    = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[4]5. SHAPE & LIMIT", hgroup("[0]WAVESHAPER",
             hslider("[0]Drive[style:knob][unit:%]", 5.0, 0.0, 50.0, 1.0)))) * 0.01 : si.smoo;
wsAsym     = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[4]5. SHAPE & LIMIT", hgroup("[0]WAVESHAPER",
             hslider("[1]Harmonics[style:knob]", 0.08, -0.3, 0.3, 0.01)))) : si.smoo;

clipDrive  = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[4]5. SHAPE & LIMIT", hgroup("[1]CLIP & LIMIT",
             hslider("[0]Soft Clip[style:knob][unit:dB]", 1.5, 0.0, 8.0, 0.1)))) : ba.db2linear : si.smoo;
limCeil    = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[4]5. SHAPE & LIMIT", hgroup("[1]CLIP & LIMIT",
             hslider("[1]Ceiling[style:knob][unit:dB]", -0.3, -2.0, -0.1, 0.05)))) : ba.db2linear : si.smoo;
limRel     = hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[4]5. SHAPE & LIMIT", hgroup("[1]CLIP & LIMIT",
             hslider("[2]Release[style:knob][unit:ms]", 40.0, 15.0, 120.0, 1.0)))) * 0.001;

// =========================================================================
// VUMETROS EN TIEMPO REAL (IN / KICK SC DUCK / OUT)
// =========================================================================
in_meter_stage(l, r) = attach(l, m), r
with {
    lvl = max(abs(l), abs(r)) : an.amp_follower(0.05) : max(0.00001) : ba.linear2db : max(-60.0) : min(0.0);
    m   = lvl : hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[5]6. METERS", hgroup("[0]LEVELS",
          vbargraph("[0]IN[unit:dB]", -60.0, 0.0))));
};

sc_meter(c, x) = attach(x, m)
with {
    m = abs(c) : max(0.0) : min(18.0) : hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[5]6. METERS", hgroup("[0]LEVELS",
        vbargraph("[1]KICK SC[unit:dB]", 0.0, 18.0))));
};

out_meter_stage(l, r) = attach(l, m), r
with {
    lvl = max(abs(l), abs(r)) : an.amp_follower(0.05) : max(0.00001) : ba.linear2db : max(-60.0) : min(0.0);
    m   = lvl : hgroup("[0]NU-SKOOL BREAKS MASTER", vgroup("[5]6. METERS", hgroup("[0]LEVELS",
          vbargraph("[2]OUT[unit:dB]", -60.0, 0.0))));
};

// =========================================================================
// MOTORES DSP
// =========================================================================

// 1. PRE: INPUT TRIM + SUBSONIC CLEAN (28Hz) + MONO MAKER + STEREO WIDTH
ms_combine(lowL, highL, lowR, highR) = outL, outR
with {
    lowMono = 0.5 * (lowL + lowR);
    midH    = 0.5 * (highL + highR);
    sideH   = 0.5 * (highL - highR) * width;
    outL    = lowMono + (midH + sideH);
    outR    = lowMono + (midH - sideH);
};

pre_stage(l, r) = (cL : fi.crossover2LR4(monoFreq)), (cR : fi.crossover2LR4(monoFreq)) : ms_combine
with {
    cL = l * inGain : fi.highpass(2, 28.0);
    cR = r * inGain : fi.highpass(2, 28.0);
};

// 1B. AUTO-KICK FREQUENCY-TRACKING SIDECHAIN (30 - 120 Hz)
pow3(v) = v * v * v;
band_energy(fc, x) = x : fi.resonbp(fc, 6.0, 1.0) : abs : an.amp_follower_ar(0.0015, 0.025) : pow3;

kick_sc_stage(l, r) = outL, outR
with {
    subSig = (0.5 * (l + r)) : fi.highpass(2, 30.0) : fi.lowpass(2, 125.0);

    envFast  = abs(subSig) : an.amp_follower_ar(0.001, 0.020) : max(0.00001) : ba.linear2db;
    envSlow  = abs(subSig) : an.amp_follower_ar(0.025, 0.065) : max(0.00001) : ba.linear2db;
    surgeDB  = max(0.0, envFast - envSlow);
    kickTrig = (surgeDB > scThresh) * (envFast > -45.0);

    e1 = band_energy(34.0, subSig);
    e2 = band_energy(40.0, subSig);
    e3 = band_energy(48.0, subSig);
    e4 = band_energy(57.0, subSig);
    e5 = band_energy(67.0, subSig);
    e6 = band_energy(79.0, subSig);
    e7 = band_energy(93.0, subSig);
    e8 = band_energy(110.0, subSig);

    eSum = e1 + e2 + e3 + e4 + e5 + e6 + e7 + e8 + 0.000000001;
    domFreq = (34.0*e1 + 40.0*e2 + 48.0*e3 + 57.0*e4 + 67.0*e5 + 79.0*e6 + 93.0*e7 + 110.0*e8) / eSum
              : max(30.0) : min(120.0);

    targetFreq = domFreq : ba.sAndH(kickTrig) : max(30.0) : min(120.0) : si.smooth(ba.tau2pole(0.003));

    duckEnv = kickTrig : an.amp_follower_ar(0.0005, scRel);
    cutDB   = -scDepth * duckEnv;

    outL = l : fi.peak_eq(cutDB, targetFreq, targetFreq / scQ) : sc_meter(cutDB);
    outR = r : fi.peak_eq(cutDB, targetFreq, targetFreq / scQ);
};

// 2. EQ QUIRURGICO 4 BANDAS (ESTILO PRO-Q)
eq_channel = fi.lowshelf(2, eqLowGain, eqLowFreq)
           : fi.peak_eq(eqLMGain, eqLMFreq, eqLMFreq / eqLMQ)
           : fi.peak_eq(eqHMGain, eqHMFreq, eqHMFreq / eqHMQ)
           : fi.highshelf(2, eqHighGain, eqHighFreq);

// 3. COMPRESOR 1: GLUE VCA CON SIDECHAIN HPF
glue_stage(l, r) = l * g, r * g
with {
    scL  = l : fi.highpass(2, glueSC);
    scR  = r : fi.highpass(2, glueSC);
    det  = max(abs(scL), abs(scR)) : an.amp_follower_ar(glueAtt, glueRel) : max(0.00001) : ba.linear2db;
    diff = det - glueThresh;
    grDB = select2(diff <= -1.5,
                   select2(diff >= 1.5, -0.75 * ((diff + 1.5) * (diff + 1.5)) / 6.0, -0.75 * diff),
                   0.0);
    g    = (grDB + glueMakeup) : ba.db2linear;
};

// 4. COMPRESOR 2: FAT PARALLEL THICKENER (ESTILO VARI-MU)
fat_stage(l, r) = outL, outR
with {
    det     = max(abs(l), abs(r)) : an.amp_follower_ar(0.006, 0.140) : max(0.00001) : ba.linear2db;
    over    = max(0.0, det - (-22.0));
    crushDB = -over * 0.80 + 5.0;
    gCrush  = crushDB : ba.db2linear;

    fatL = ma.tanh((l * gCrush) * 1.2) / 1.2;
    fatR = ma.tanh((r * gCrush) * 1.2) / 1.2;

    dryMix = 1.0 - (fatAmount * 0.30);
    wetMix = fatAmount * 0.45;

    outL = l * dryMix + fatL * wetMix;
    outR = r * dryMix + fatR * wetMix;
};

// 5. MAXIMUS 3-BAND MASTER
max_band(att, rel, thresh, amt, bandGain, x) = satOut * bandGain
with {
    env   = abs(x) : an.amp_follower_ar(att, rel) : max(0.00001) : ba.linear2db;
    over  = max(0.0, env - thresh);
    grDB  = (-over * 0.65) * amt;
    compX = x * (grDB : ba.db2linear);

    drv    = 1.0 + maxSat * 1.2;
    satOut = ma.tanh(compX * drv) / drv;
};

maximus_channel(x) = x : fi.crossover3LR4(120.0, 2800.0) : (
    (max_band(0.025, 0.180, -16.0, maxLowCmp, maxLowGain)),
    (max_band(0.012, 0.120, -16.0, maxMidCmp, maxMidGain)),
    (max_band(0.005, 0.080, -18.0, maxHiCmp,  maxHiGain))
) :> _;

// 6. WAVESHAPER ARMONICO COMPENSADO + DC BLOCKER
waveshaper_channel(x) = (x * (1.0 - wsDrive) + shaped * wsDrive) : fi.dcblocker
with {
    k      = 1.0 + wsDrive * 2.0;
    biased = x + wsAsym * (x * x);
    norm   = max(0.001, ma.tanh(k));
    shaped = ma.tanh(biased * k) / norm;
};

// 7. SOFT CLIPPER PRE-LIMITER
soft_clip_channel(x) = shaped
with {
    u      = x * clipDrive;
    a      = abs(u);
    sgn    = select2(u < 0, 1.0, -1.0);
    shaped = select2(a >= 0.80, u, sgn * (0.80 + 0.20 * ma.tanh((a - 0.80) / 0.20)));
};

// 8. BRICKWALL LIMITER FINAL
limiter_stage(l, r) = outL, outR
with {
    det    = max(abs(l), abs(r)) : an.amp_follower_ar(0.0001, limRel) : max(0.00001) : ba.linear2db;
    ceilDB = limCeil : ba.linear2db;
    over   = max(0.0, det - ceilDB);
    g      = (-over) : ba.db2linear;

    outL = (l * g) : max(-limCeil) : min(limCeil);
    outR = (r * g) : max(-limCeil) : min(limCeil);
};

// =========================================================================
// CADENA MAESTRA ESTEREO COMPLETA
// =========================================================================
process(l, r) = (l, r)
              : in_meter_stage
              : pre_stage
              : kick_sc_stage
              : (eq_channel, eq_channel)
              : glue_stage
              : fat_stage
              : (maximus_channel, maximus_channel)
              : (waveshaper_channel, waveshaper_channel)
              : (soft_clip_channel, soft_clip_channel)
              : limiter_stage
              : out_meter_stage;
