% الخطوة 5: الاختبار النهائي على صورة خارجية - المهندس أصيل
clear; clc;

% 1. تحميل الموديل اللي تعبنا عليه
load('Tire_AI_Model.mat');

% 2. اختيار صورة من الجهاز
[file, path] = uigetfile({'*.jpg;*.png;*.jpeg;*.webp'}, 'اختر صورة إطار لفحصها يا أصيل');
if isequal(file,0)
    disp('كنسلت الاختيار؟ شكلك خفت من النتيجة!');
else
    fullPath = fullfile(path, file);
    img = imread(fullPath);
    
    % 3. تجهيز الصورة (تغيير الحجم لـ 224x224)
    imgResized = imresize(img, [224 224]);
    
    % 4. الفحص (Prediction)
    [label, scores] = classify(trainedNet, imgResized);
    accuracy = max(scores) * 100;
    
    % 5. عرض النتيجة بشكل احترافي
    figure;
    imshow(img);
    if char(label) == "defective"
        resultText = sprintf('النتيجة: إطار تالف (Defective) \n الدقة: %.2f%%', accuracy);
        title(resultText, 'Color', 'red', 'FontSize', 14);
    else
        resultText = sprintf('النتيجة: إطار سليم (Good) \n الدقة: %.2f%%', accuracy);
        title(resultText, 'Color', 'green', 'FontSize', 14);
    end
    disp(['تم الفحص بنجاح! النتيجة: ', char(label)]);
end