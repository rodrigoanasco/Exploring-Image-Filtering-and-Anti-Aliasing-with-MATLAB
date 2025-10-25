%% Asignment1.m
%Name: Rodrigo Anasco
%Student Number: 301573053

% Honor Statement:
% I have not cheated in any way when doing this assignment, I did it on my 
% own. I may have asked questions about the assignment on Coursys, I know 
% that s totally fine and even encouraged. I also already know that this 
% class is graded on a curve. I realize that if I cheat and by some miracle
% not get caught, any increase in my grade will in turn shift the curve and
% result in lower grades for my classmates. Any undeserved extra grade 
% would come at the cost of all others. 
% That’s horrible! I would never do it.

%% Part 1: Take pictures and name them

%Picture of Snoopy (taken by me)
LP = rgb2gray(im2double(imread("snupy.jpg")));
LP = LP(1:2500, 1:2500);
LP = imresize(LP, [500, 500]);

%Picture of a chess board from a Romero Britto gallery (taken by  me)
HP = rgb2gray(im2double(imread("chess.jpg")));
HP = HP(500:3500, :);
HP = imresize(HP, [500, 500]);

%Both images are cropped and then resized
%Exported the images
imwrite(LP, 'LP.png');
imwrite(HP, 'HP.png');

%% Part 2: Compute frequency representations

%I take the Fourier transformations of both of them
LP_fou = fft2(LP);
HP_fou = fft2(HP);


%Then I compute the magnitude of the Fourier coefficients, divide them by
%75 for a better visualization (I tried with the sum of all the values but
%it was not being displayed, so I used 75). Then I use the ffshift to
%rearrange the zero frequency component to the center of the image
LP_fou_mag = fftshift(abs(LP_fou)/75);
HP_fou_mag = fftshift(abs(HP_fou)/75);

LP_fou_disp = LP_fou_mag;
HP_fou_disp = HP_fou_mag;

%Export
imwrite(LP_fou_disp, 'LP-freq.png');
imwrite(HP_fou_disp, 'HP-freq.png');


%% Part 3: Visualize kernels
%I first defien the sobel kernel, when applied it highlights areas of high
%intensity change
sobelX = [-1 0 1; -2 0 2; -1 0 1];

%Then created a 2D gaussian kernel, in this case 21x21 and with a std of
%2.5
gaus_size = 21;
gaus_sigma = 2.5;
gaus_kernel = fspecial('gaussian', gaus_size, gaus_sigma);

%Display them to check how it looks and save the gaussian surface result
figure;
surf(gaus_kernel);
title('Gaussian Kernel');
saveas(gcf, 'gaus-surf.png');

%Create the dog_kernel
dog_kernel = conv2(gaus_kernel, sobelX, 'same');

%Display to see how it looks and also save the image
figure;
surf(dog_kernel);
title('DoG Kernel');
saveas(gcf, 'dog-surf.png');

%% 3.1 Filter HP and LP with Gaussian (spatial domain)

%I apply the gaussian kernel (smoothing both images)
HP_filt = imfilter(HP, gaus_kernel);
LP_filt = imfilter(LP, gaus_kernel);

%Then I compute the 2D Fourier transformation
HP_filt_fou = fft2(HP_filt);
LP_filt_fou = fft2(LP_filt);


HP_filt_mag = fftshift(abs(HP_filt_fou));
LP_filt_mag = fftshift(abs(LP_filt_fou));

%Same as before, I am using 200 to adjust the visualization, just with the
%sum there was no success
HP_filt_disp = HP_filt_mag / 200;
LP_filt_disp = LP_filt_mag / 200;

%Export
imwrite(HP_filt, 'HP-filt.png');
imwrite(HP_filt_disp,'HP-filt-freq.png');
imwrite(LP_filt, 'LP-filt.png');
imwrite(LP_filt_disp, 'LP-filt-freq.png');

%% 3.2 Apply DoG filter in the frequency domain

%Create DoG filter in the frequency domain
DoG_fou = fft2(dog_kernel, 500, 500);

%Apply Dog filter to High-Pass image
HP_dogfilt_fou = HP_fou .* DoG_fou;
HP_dogfilt = ifft2(HP_dogfilt_fou);
HP_dogfilt_fou2 = fft2(HP_dogfilt);

%Shift, take magnitude, normalize for visualization
HP_dog_mag = fftshift(abs(HP_dogfilt_fou2));
HP_dog_disp = HP_dog_mag / 200;

%Export
imwrite(mat2gray(real(HP_dogfilt)), 'HP-dogfilt.png');
imwrite(HP_dog_disp, 'HP-dogfilt-freq.png');

%Now apply the Dog filter in the Low-Pass image
LP_dogfilt_fou = LP_fou .* DoG_fou;
LP_dogfilt     = ifft2(LP_dogfilt_fou);
LP_dogfilt_fou2= fft2(LP_dogfilt);

%Shift, take magnitude, normalize for visualization
LP_dog_mag  = fftshift(abs(LP_dogfilt_fou2));
LP_dog_disp = LP_dog_mag / 200;

%Export
imwrite(LP_dogfilt, 'LP-dogfilt.png');
imwrite(LP_dog_disp, 'LP-dogfilt-freq.png');

%% 4. Anti-aliasing
%Downsample by a factor of 2 (so I just keep every 2nd pixel)
HP_sub2 = HP(1:2:end, 1:2:end);
LP_sub2 = LP(1:2:end, 1:2:end);

%Compute a Fourier transformation
HP_sub2_fou = fft2(HP_sub2);
LP_sub2_fou = fft2(LP_sub2);

%Shift, take magnitude and normalize
HP_sub2_mag = fftshift(abs(HP_sub2_fou));
LP_sub2_mag = fftshift(abs(LP_sub2_fou));
HP_sub2_disp = HP_sub2_mag / 200;
LP_sub2_disp = LP_sub2_mag / 200;

%Save the results
imwrite(HP_sub2, 'HP-sub2.png');
imwrite(HP_sub2_disp, 'HP-sub2-freq.png');
imwrite(LP_sub2, 'LP-sub2.png');
imwrite(LP_sub2_disp, 'LP-sub2-freq.png');

%Now, downsample by 4
HP_sub4 = HP(1:4:end, 1:4:end);
LP_sub4 = LP(1:4:end, 1:4:end);

%Compute Fourier transformation
HP_sub4_fou = fft2(HP_sub4);
LP_sub4_fou = fft2(LP_sub4);

%Shift, take magnitude and normalize
HP_sub4_mag = fftshift(abs(HP_sub4_fou));
LP_sub4_mag = fftshift(abs(LP_sub4_fou));
HP_sub4_disp = HP_sub4_mag / 100;
LP_sub4_disp = LP_sub4_mag / 100;

%Save results
imwrite(HP_sub4, 'HP-sub4.png');
imwrite(HP_sub4_disp, 'HP-sub4-freq.png');
imwrite(LP_sub4, 'LP-sub4.png');
imwrite(LP_sub4_disp, 'LP-sub4-freq.png');

%Anti-aliasing with gaussian before downsampling
%This first case is for gaussian downsampled by factor 2
gaussub2 = fspecial('gaussian', 15, 1.0);
HP_sub2   = imfilter(HP, gaussub2);
HP_sub2_aa = HP_sub2(1:2:end, 1:2:end);

%shift, take magnitude and normalize
HP_sub2_aa_fou = fft2(HP_sub2_aa);
HP_sub2_aa_mag = fftshift(abs(HP_sub2_aa_fou));
HP_sub2_aa_disp= HP_sub2_aa_mag / 200;

%save the values
imwrite(HP_sub2_aa, 'HP-sub2-aa.png');
imwrite(HP_sub2_aa_disp, 'HP-sub2-aa-freq.png');

%Now do the gaussian for a factor of 4
gaussub4 = fspecial('gaussian', 25, 2.0);
HP_sub4   = imfilter(HP, gaussub4);
HP_sub4_aa = HP_sub4(1:4:end, 1:4:end);

%shift, take magnitude and normalize
HP_sub4_aa_fou = fft2(HP_sub4_aa);
HP_sub4_aa_mag = fftshift(abs(HP_sub4_aa_fou));
HP_sub4_aa_disp= HP_sub4_aa_mag / 200;

%Save
imwrite(HP_sub4_aa,'HP-sub4-aa.png');
imwrite(HP_sub4_aa_disp,'HP-sub4-aa-freq.png');

%% 5. Canny edge detection thresholding
%Apply the canny edge detection with different thresholds
hp_opt = edge(HP, 'canny', [0.03, 0.10]);
hp_ll  = edge(HP, 'canny', [0.01, 0.10]);
hp_hl  = edge(HP, 'canny', [0.06, 0.10]);
hp_lh  = edge(HP, 'canny', [0.04, 0.08]);
hp_hh  = edge(HP, 'canny', [0.04, 0.16]);

%Save the HP edge detection results
imwrite(hp_opt,'HP-canny-optimal.png');
imwrite(hp_ll, 'HP-canny-lowlow.png');
imwrite(hp_hl, 'HP-canny-highlow.png');
imwrite(hp_lh, 'HP-canny-lowhigh.png');
imwrite(hp_hh, 'HP-canny-highhigh.png');

%Do the same with the LP
lp_opt = edge(LP,'canny', [0.025, 0.06]);
lp_ll  = edge(LP,'canny', [0.01, 0.06]);
lp_hl  = edge(LP,'canny', [0.08, 0.1]);
lp_lh  = edge(LP,'canny', [0.025, 0.045]);
lp_hh  = edge(LP,'canny', [0.025, 0.18]);

imwrite(lp_opt,'LP-canny-optimal.png');
imwrite(lp_ll,'LP-canny-lowlow.png');
imwrite(lp_hl,'LP-canny-highlow.png');
imwrite(lp_lh,'LP-canny-lowhigh.png');
imwrite(lp_hh,'LP-canny-highhigh.png');

