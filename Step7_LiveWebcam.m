% الخطوة 7: الفحص المباشر عبر كاميرا اللابتوب - المهندس أصيل الدريويش
clear; clc;
close all;

% 1. تحميل الموديل (الوحش) اللي تعبنا عليه
if exist('Tire_AI_Model.mat', 'file')
    load('Tire_AI_Model.mat');
    disp('كفو! تم تحميل الموديل بنجاح.. جاري تشغيل الكاميرا.');
else
    error('يا أصيل.. ملف الموديل .mat مو موجود!');
end

% 2. تشغيل الكاميرا (تأكد إنها مو مستخدمة في برنامج ثاني مثل زوم أو تيمز)
try
    camera = webcam; 
catch
    error('يا أصيل.. المات لاب مو قادر يوصل للكاميرا. تأكد إنها مشبوكة وثبّت الـ Support Package');
end

% إنشاء نافذة العرض
h = figure('Name', 'مشروع أصيل - فحص الإطارات المباشر', 'NumberTitle', 'off');

% 3. حلقة الفحص اللحظي (Live Loop)
disp('التدريب المباشر بدأ.. وجه الكاميرا للإطار أو صورة من جوالك!');

while ishandle(h)
    % أخذ لقطة من الكاميرا
    img = snapshot(camera);
    
    % تجهيز الصورة للموديل (تغيير الحجم لـ 224x224)
    imgResized = imresize(img, [224 224]);
    
    % الفحص اللحظي (Prediction)
    [label, scores] = classify(trainedNet, imgResized);
    accuracy = max(scores) * 100;
    
    % عرض النتيجة على الشاشة
    imshow(img);
    if char(label) == "defective"
        title(['النتيجة: تالف (Defective) - دقة: ', num2str(accuracy, '%.1f'), '%'], 'Color', 'r', 'FontSize', 16);
    else
        title(['النتيجة: سليم (Good) - دقة: ', num2str(accuracy, '%.1f'), '%'], 'Color', 'g', 'FontSize', 16);
    end
    
    drawnow; % تحديث الرسم البياني فوراً
end

% إغلاق الكاميرا عند قفل النافذة
clear camera;
disp('تم إغلاق الكاميرا بنجاح.');