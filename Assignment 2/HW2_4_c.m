clear, clearvars, clc, close all

I1 = double(imread("T1.jpg"));
I2 = 255*(I1.^2)/max(I1(:).^2) + 1;

shifts = -10:1:10;

binw = 10;
nb = ceil((255+1)/binw);

rho = nan(size(shifts));
qmi = nan(size(shifts));
mi  = nan(size(shifts));

for k = 1:numel(shifts)
    tx = shifts(k);
    [I2shifted, Mshift] = shiftX(I2, tx);
    I1valid = I1(Mshift);
    I2valid = I2shifted(Mshift);
    rho(k) = sum((I1valid-mean(I1valid)).*(I2valid-mean(I2valid)))/sqrt(sum((I1valid-mean(I1valid)).^2)*sum((I2valid-mean(I2valid)).^2));
    
    bin1 = ceil((I1valid + 1)/binw);
    bin2 = ceil((I2valid + 1)/binw);

    P12 = zeros(nb, nb);
    for i = 1:numel(bin1)
        P12(bin1(i), bin2(i)) = P12(bin1(i), bin2(i)) + 1;
    end

    P12 = P12/sum(P12(:));
    P1 = sum(P12, 2);
    P2 = sum(P12, 1);
    PProd = P1*P2;
    qmi(k) = sum((P12 - PProd).^2, "all");

    newmask = P12>0; % takes care of all cases when any of P12, P1 or P2 is zero
    mi(k) = sum(P12(newmask) .* log(P12(newmask) ./ PProd(newmask) ), "all");
end

figure; plot(shifts, rho, '-o'); xlabel('tx'); ylabel('\rho'); title('Correlation vs tx');
figure; plot(shifts, qmi, '-o'); xlabel('tx'); ylabel('QMI'); title('Quadratic Mutual Information vs tx');
figure; plot(shifts, mi, '-o'); xlabel('tx'); ylabel('MI'); title('Mutual Information vs tx');

function [Ishift, MaskShift] = shiftX(I, tx)
    [H,W] = size(I);
    Ishift = zeros(H,W);
    MaskShift = false(H,W);

    if tx >= 0
        Ishift(:, tx+1:W) = I(:, 1:W-tx);
        MaskShift(:, tx+1:W) = true;
    else
        Ishift(:, 1:W+tx) = I(:, 1-tx:W);
        MaskShift(:, 1:W+tx) = true;
    end
end