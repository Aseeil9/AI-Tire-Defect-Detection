% الخطوة 3: تجهيز الموديل العالمي وتعديله - أصيل الدريويش
% 1. تحميل موديل ResNet-50
% (إذا طلع لك خطأ أحمر، اضغط على الرابط اللي بيطلعه المات لاب وحمّل الـ Add-on)
net = resnet50;

% 2. تحويل الموديل لهيكل قابل للتعديل (Layer Graph)
lgraph = layerGraph(net);

% 3. استبدال آخر طبقتين عشان تناسب فئتين (Good & Defective)
numClasses = numel(categories(imdsTrain.Labels));

% طبقة الربط الجديدة
newFC = fullyConnectedLayer(numClasses, 'Name', 'new_fc', ...
    'WeightLearnRateFactor', 10, 'BiasLearnRateFactor', 10);

% طبقة التصنيف النهائية
newClass = classificationLayer('Name', 'new_classoutput');

% تنفيذ الاستبدال في الهيكل
lgraph = replaceLayer(lgraph, 'fc1000', newFC);
lgraph = replaceLayer(lgraph, 'ClassificationLayer_fc1000', newClass);

disp('تم تجهيز "الوحش" ResNet-50 وتعديل الطبقات بنجاح يا أصيل!');