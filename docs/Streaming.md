# Chunk boundaries and startup

A sample offset counts rows from zero. A block carries all channels in fixed order. A successful call returns both causal outputs and advances the offset. The caller owns the state. A gap, repeated offset or malformed sample block must leave the last accepted delay lines intact.

```matlab
addpath lab
[b,s] = readDesign('pair');
st = startStream(b,s,2);
[st,out] = acceptBlock(st,[1 0; 0 1],0);
snap = checkpoint(st,500,["left" "right"]);
st = resumeStream(snap,b,s,500,["left" "right"],2);
[st,out] = acceptBlock(st,[0 0],2);
```

Use trusted in-memory checkpoints only. Reject changed rate, channel order, filters or offset. Recover by replaying from the last good checkpoint with the missing samples. If samples are unavailable, close the segment, start at offset zero and mark startup again. The example does not fill gaps or persist data.

Chunk replay splits 30,000 rows into 1, 799, 2, 801 and 28,397 samples. Both output columns must match the one-call calculation. Restarting at row 803 gives a different result. At the end, flushFir returns the remaining finite convolution tail. The IIR has no exact finite flush.

## Settling criterion

The force tones repeat every two seconds. Compare against repetitions of the final cycle. Find the last error above 0.0001 arbitrary units and report the next sample time. The force IIR gives 116.07 seconds. If the last sample still exceeds tolerance, return NaN. A brief crossing cannot establish settling. The reference is empirical, so change the record length and tolerance before generalizing this result.
