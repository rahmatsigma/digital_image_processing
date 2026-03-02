% TUGAS IMPLEMENTASI OPERASI DASAR PEMROSESAN CITRA
clc; clear; close all;
pkg load image;

I1 = imread('gambar1.jpeg');
I2 = imread('gambar2.jpeg');

% Resize gambar2
% operasi aritmatika dan blending
[rows, cols, ~] = size(I1);
I2 = imresize(I2, [rows, cols]);

% 1 OPERASI TITIK
% a. Konversi RGB ke Grayscale
R = double(I1(:,:,1));
G = double(I1(:,:,2));
B = double(I1(:,:,3));

% Metode Rata-rata
gray_avg = uint8((R + G + B) / 3);
% Metode Luminance
gray_lum = uint8(0.299*R + 0.587*G + 0.114*B);

figure('Name', '1. Operasi Titik: Grayscale & Negatif');
subplot(1,3,1), imshow(I1), title('Citra Asli');
subplot(1,3,2), imshow(gray_avg), title('Gray (Rata-rata)');
subplot(1,3,3), imshow(gray_lum), title('Gray (Luminance)');

% b. Citra Negatif
negatif = 255 - gray_lum;
figure('Name', 'Citra Negatif');
imshow(negatif); title('Citra Negatif');

% c. Brightness Adjustment & HISTOGRAM
% uint8
bright_pos = gray_lum + 75;  % terang
bright_neg = gray_lum - 75;  % gelap

figure('Name', 'Bonus: Brightness & Histogram');
subplot(2,3,1), imshow(bright_neg), title('Gelap (b = -75)');
subplot(2,3,2), imshow(gray_lum), title('Normal');
subplot(2,3,3), imshow(bright_pos), title('Terang (b = +75)');
subplot(2,3,4), imhist(bright_neg), title('Hist Gelap');
subplot(2,3,5), imhist(gray_lum), title('Hist Normal');
subplot(2,3,6), imhist(bright_pos), title('Hist Terang');

% d. Thresholding (Citra Biner) minimal 2 nilai
T1 = 100;
T2 = 180;
biner1 = gray_lum > T1;
biner2 = gray_lum > T2;

figure('Name', '1. Operasi Titik: Thresholding');
subplot(1,2,1), imshow(biner1), title(['Biner (T = ', num2str(T1), ')']);
subplot(1,2,2), imshow(biner2), title(['Biner (T = ', num2str(T2), ')']);


% ARITMATIKA
add_img = I1 + I2;  % jika > 255, uint8 otomatis clipping
sub_img = I1 - I2;  % jika < 0, uint8 otomatis clipping
mul_img = gray_lum * 2; % perkalian dengan skalar (c=2)

figure('Name', '2. Operasi Aritmatika');
subplot(1,3,1), imshow(add_img), title('Penjumlahan (I1 + I2)');
subplot(1,3,2), imshow(sub_img), title('Pengurangan (I1 - I2)');
subplot(1,3,3), imshow(mul_img), title('Perkalian Skalar (x2)');


% FILTERING
% noise
noisy_img = imnoise(gray_lum, 'salt & pepper', 0.05);

% mean filter 3x3 (Mask 1/9)
mask = ones(3, 3) / 9;
filtered_img = imfilter(noisy_img, mask);

figure('Name', '3. Operasi Lokal: Mean Filter 3x3');
subplot(1,2,1), imshow(noisy_img), title('Sebelum (Noisy)');
subplot(1,2,2), imshow(filtered_img), title('Sesudah (Filtered)');


% BOOLEAN
% 2 citra biner
[x, y] = meshgrid(1:cols, 1:rows);
B1 = ((x - cols/2).^2 + (y - rows/2).^2) <= 100^2; % Lingkaran tengah
B2 = (x > cols/3 & x < 2*cols/3 & y > rows/3 & y < 2*rows/3); % Kotak

op_and = B1 & B2;
op_or  = B1 | B2;
op_not = ~B1;

figure('Name', '4. Operasi Boolean');
subplot(2,3,1), imshow(B1), title('Biner 1 (A)');
subplot(2,3,2), imshow(B2), title('Biner 2 (B)');
subplot(2,3,4), imshow(op_and), title('AND (A & B)');
subplot(2,3,5), imshow(op_or), title('OR (A | B)');
subplot(2,3,6), imshow(op_not), title('NOT (~A)');


% IMAGE BLENDING
% O = alpha * I1 + (1 - alpha) * I2
alpha1 = 0.3;
alpha2 = 0.5;
alpha3 = 0.7;

% konversi ke double, lalu ke uint8
blend1 = uint8(alpha1 * double(I1) + (1 - alpha1) * double(I2));
blend2 = uint8(alpha2 * double(I1) + (1 - alpha2) * double(I2));
blend3 = uint8(alpha3 * double(I1) + (1 - alpha3) * double(I2));

figure('Name', '5. Image Blending');
subplot(1,3,1), imshow(blend1), title('Alpha = 0.3');
subplot(1,3,2), imshow(blend2), title('Alpha = 0.5');
subplot(1,3,3), imshow(blend3), title('Alpha = 0.7');

disp('Semua operasi berhasil dijalankan!');
