function result = compare_runs(tRef, yRef, tOther, yOther, tol)
%COMPARE_RUNS Back-to-back comparison of two simulation runs (for example MIL and SIL).
%   Passes when the second run covers the first and differs by at most tol.

covered = tOther(1) <= tRef(1) + 1e-9 && tOther(end) >= tRef(end) - 1e-9;
[tOther, k] = unique(tOther);
difference = abs(interp1(tOther, yOther(k), tRef, 'linear', 'extrap') - yRef);
result = struct('maxError', max(difference), 'pass', covered && all(difference <= tol));
end
