% الخطوة 6: التقييم النهائي ورسم مصفوفة الحيرة - المهندس أصيل
clear; clc;

% 1. تحميل الموديل والبيانات
load('Tire_AI_Model.mat'); 
rootFolder = 'D:\Tire_AI_Project'; 

imds = imageDatastore(rootFolder, 'IncludeSubfolders', true, 'LabelSource', 'foldernames');
[~, imdsValidation] = splitEachLabel(imds, 0.8, 'randomize');
augimdsValidation = augmentedImageDatastore([224 224], imdsValidation, 'ColorPreprocessing', 'gray2rgb');

% 2. توقع النتائج (Prediction)
predictedLabels = classify(trainedNet, augimdsValidation);
actualLabels = imdsValidation.Labels;

% 3. حساب الدقة
accuracy = mean(predictedLabels == actualLabels);

% 4. رسم مصفوفة الحيرة (Confusion Matrix) بشكل احترافي
figure('Name', 'نتائج مشروع أصيل - Confusion Matrix');
plotconfusion(actualLabels, predictedLabels);

% إضافة العنوان بشكل صحيح في سطر منفصل
txtTitle = sprintf('Final Accuracy: %.2f%%', accuracy*100);
title(txtTitle, 'FontSize', 14);

fprintf('كفو يا أصيل! الدقة النهائية هي: %.2f%%\n', accuracy * 100);