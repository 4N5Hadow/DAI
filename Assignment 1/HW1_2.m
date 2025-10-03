clear, clearvars, clc
% Assuming n>1 (old standard deviation defined in that case only)

% Testing
n = 10;
A = sort(randn(1, n));
A = unique(A, 'stable');
x = randn(1);

OldMean   = mean(A);
OldMedian = median(A);
OldStd    = std(A);

NewMean_upd   = UpdateMean(OldMean, x, n);
NewMedian_upd = UpdateMedian(OldMedian, x, A, n);
NewStd_upd    = UpdateStd(OldMean, OldStd, NewMean_upd, x, n);

A_new     = sort([A, x]);
NewMean   = mean(A_new);
NewMedian = median(A_new);
NewStd    = std(A_new);

fprintf('Mean difference = %.2e\n', NewMean_upd - NewMean);
fprintf('Median difference = %.2e\n', NewMedian_upd - NewMedian);
fprintf('Std difference = %.2e\n', NewStd_upd - NewStd);

% Required Functions
function newMean = UpdateMean (OldMean, NewDataValue, n)
    newMean = (OldMean*n + NewDataValue)/(n+1);
end

function newMedian = UpdateMedian (oldMedian, NewDataValue, A, n)
    if oldMedian == NewDataValue
        newMedian = oldMedian;
    else
        if mod(n,2)==1
            newMedian = median([NewDataValue A((n-1)/2) A((n+1)/2) A((n+3)/2)]);
        else
            newMedian = median([NewDataValue A(n/2) A((n/2)+1)]);
        end
    end
end

function newStd = UpdateStd (OldMean, OldStd, NewMean, NewDataValue, n)
    oldsquaresum = (OldStd^2)*(n-1)+(OldMean^2)*n;
    newStd = sqrt((oldsquaresum + NewDataValue^2)/n - (n+1)*NewMean^2/n);
end