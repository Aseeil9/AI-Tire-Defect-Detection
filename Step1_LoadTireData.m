% الخطوة 1 المطورة: اختيار المجلد وتجهيز البيانات - أصيل الدريويش
clear; clc;

% 1. بيفتح لك نافذة.. اختر منها مجلد مشروع الإطارات الرئيسي
rootFolder = uigetdir('D:\', 'يا أصيل.. اختر مجلد مشروع الإطارات');

% فحص إذا كنسلت الاختيار
if isequal(rootFolder,0)
   error('لازم تختار المجلد عشان نبدأ يا بطل!');
else
   fprintf('تم اختيار المسار بنجاح: %s\n', rootFolder);
end

% 2. لقط الصور وتسميتها تلقائياً
imds = imageDatastore(rootFolder, ...
    'IncludeSubfolders', true, ...
    'LabelSource', 'foldernames');

% 3. فحص الأعداد والنتائج
labelCount = countEachLabel(imds);
disp('الأعداد اللي لقطها المات لاب الحين:');
disp(labelCount);

% 4. عرض عينة
figure('Name', 'فحص الإطارات - أصيل');
perm = randperm(numel(imds.Files), 12);
for i = 1:12
    subplot(3,4,i);
    imshow(readimage(imds, perm(i)));
    title(char(imds.Labels(perm(i))));
end