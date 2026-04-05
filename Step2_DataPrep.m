% الخطوة 2: تقسيم البيانات وتجهيز المعالجة (النسخة النهائية) - أصيل الدريويش
% ----------------------------------------------------------------------

% 1. تقسيم البيانات (80% للتدريب و 20% للاختبار)
% المات لاب بيختار الصور عشوائياً عشان يضمن عدالة التدريب
[imdsTrain, imdsValidation] = splitEachLabel(imds, 0.8, 'randomize');

% 2. تحديد حجم الصور اللي يحتاجها الموديل العالمي (ResNet-50)
inputSize = [224 224 3];

% 3. إعداد تقنية "تدبيل الصور" (Data Augmentation)
% هذي الحركة تقوي الموديل وتخليه "قنّاص" للعيوب بكل الزوايا
imageAugmenter = imageDataAugmenter( ...
    'RandRotation', [-20 20], ...   % تدوير عشوائي خفيف
    'RandXReflection', true, ...    % قلب الصورة أفقياً
    'RandYReflection', true, ...    % قلب الصورة رأسيًا
    'RandXTranslation', [-30 30], ...
    'RandYTranslation', [-30 30]);

% 4. إنشاء مخازن الصور المعالجة (Augmented Image Datastores)
% ملاحظة: أضفنا 'ColorPreprocessing' لتوحيد جميع الصور لـ RGB (3 قنوات)
augimdsTrain = augmentedImageDatastore(inputSize(1:2), imdsTrain, ...
    'DataAugmentation', imageAugmenter, ...
    'ColorPreprocessing', 'gray2rgb'); % << حل مشكلة الألوان هنا

augimdsValidation = augmentedImageDatastore(inputSize(1:2), imdsValidation, ...
    'ColorPreprocessing', 'gray2rgb'); % << توحيد الألوان لبيانات الاختبار أيضاً

% 5. رسائل تأكيد في الـ Command Window
disp('---------------------------------------------------------');
disp('كفو يا أصيل! تم تقسيم البيانات وتوحيد الألوان بنجاح.');
fprintf('عدد صور التدريب: %d\n', numel(imdsTrain.Files));
fprintf('عدد صور الاختبار: %d\n', numel(imdsValidation.Files));
disp('الآن أنت جاهز لتشغيل Step3 ثم Step4 للتدريب.');
disp('---------------------------------------------------------');