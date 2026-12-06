function amplitude = normalized_array_factor(phase, elementCount)
%NORMALIZED_ARRAY_FACTOR Magnitude of the mean phasor for a uniform array.
%   PHASE is the adjacent-element phase in radians. ELEMENTCOUNT is the
%   number of equally weighted elements. The output has PHASE's dimensions.
    phasorSum = zeros(size(phase));
    for elementIndex = 0:(elementCount - 1)
        phasorSum = phasorSum + exp(1i * elementIndex * phase);
    end
    amplitude = abs(phasorSum) / elementCount;
end
