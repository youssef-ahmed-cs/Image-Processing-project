function varargout = project(varargin)

gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @project_OpeningFcn, ...
                   'gui_OutputFcn',  @project_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end

function project_OpeningFcn(hObject, eventdata, handles, varargin)
handles.output = hObject;
guidata(hObject, handles);

function varargout = project_OutputFcn(hObject, eventdata, handles)
varargout{1} = handles.output;

function pushbutton1_Callback(hObject, eventdata, handles)

function pushbutton2_Callback(hObject, eventdata, handles)

function popupmenu1_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
imshow(img);

function popupmenu1_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function edit1_Callback(hObject, eventdata, handles)

function edit1_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function Binary_Img_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
binary = im2bw(img);
imshow(binary);


function Contrast_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
min = get(handles.edit2, 'String');
max = get(handles.edit3, 'String');
minn = str2double(min);
maxn = str2double(max);
imshow(Contrast(img,minn,maxn));



function edit2_Callback(hObject, eventdata, handles)

function edit2_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit3_Callback(hObject, eventdata, handles)
function edit3_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function Brightness_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str = get(handles.edit4, 'String');
num = str2double(str);
imshow(DarknessBrightness(img,'+',num));



function edit4_Callback(hObject, eventdata, handles)

function edit4_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function Darkness_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str = get(handles.edit6, 'String');
num = str2double(str);
imshow(DarknessBrightness(img,'-',num));


function edit6_Callback(hObject, eventdata, handles)
function edit6_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function Gamma_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit7, 'String');
num1 = str2double(str1);
str2 = get(handles.edit8, 'String');
num2 = str2double(str2);
imshow(Gamma(img, num1, num2));


function edit7_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit8_Callback(hObject, eventdata, handles)
function edit8_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function Histogram_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
Histogram( img);


function HistiogramEquation_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
HistiogramEquation(img);


function Log_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit9, 'String');
num1 = str2double(str1);
imshow(Log(img, num1));



function edit9_Callback(hObject, eventdata, handles)


function edit9_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function InvLog_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit10, 'String');
num1 = str2double(str1);
imshow(InvLog(img, num1));



function edit10_Callback(hObject, eventdata, handles)

function edit10_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function Negative_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
imshow(Negative(img));


function popupmenu3_Callback(hObject, eventdata, handles)
function popupmenu3_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function Blur_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
items = get(handles.popupmenu3, 'String');
idx = get(handles.popupmenu3, 'Value');
str1 = strtrim(items{idx});
num1 = str2double(str1);
imshow( ApplyFilter(img, 'blur', num1));


function popupmenu4_Callback(hObject, eventdata, handles)
function popupmenu4_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function Sharpe_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
items = get(handles.popupmenu4, 'String');
idx = get(handles.popupmenu4, 'Value');
str1 = strtrim(items{idx});
num1 = str2double(str1);
imshow( ApplyFilter(img, 'sharpe', num1));


function popupmenu5_Callback(hObject, eventdata, handles)

function popupmenu5_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function Edge_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
items = get(handles.popupmenu5, 'String');
idx = get(handles.popupmenu5, 'Value');
str1 = strtrim(items{idx});
num1 = str2double(str1);
imshow( ApplyFilter(img, 'edge', num1));

function popupmenu6_Callback(hObject, eventdata, handles)


function popupmenu6_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function Frequancyfilter_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit11, 'String');
D0 = str2double(str1);
index = get(handles.popupmenu6, 'Value');
items = get(handles.popupmenu7, 'String');
idx = get(handles.popupmenu7, 'Value');
filterType = strtrim(items{idx});
imshow(frequency_filter(img, D0, index-1, filterType));



function popupmenu7_Callback(hObject, eventdata, handles)
function popupmenu7_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit11_Callback(hObject, eventdata, handles)
function edit11_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function Adaptive_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit12, 'String');
Smax = str2double(str1);
str1 = get(handles.edit13, 'String');
filtersize = str2double(str1);
imshow(Adaptive(img, Smax, filtersize),[]);


function edit12_Callback(hObject, eventdata, handles)
function edit12_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit13_Callback(hObject, eventdata, handles)
function edit13_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function Arithmetic_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit15, 'String');
filtersize = str2double(str1);
imshow(ArithmeticFilter( img,filtersize ),[]);

function edit15_Callback(hObject, eventdata, handles)
function edit15_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function Harmonic_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit16, 'String');
filtersize = str2double(str1);
imshow(HarmonicFilter( img,filtersize ),[]);



function edit16_Callback(hObject, eventdata, handles)
function edit16_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function pushbutton24_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit17, 'String');
ps = str2double(str1);
str1 = get(handles.edit18, 'String');
pp = str2double(str1);
imshow(Saltandpepper( img,ps,pp ));



function edit17_Callback(hObject, eventdata, handles)
function edit17_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit18_Callback(hObject, eventdata, handles)

function edit18_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function gussian_noise_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit55, 'String');
a = str2double(str1);
str1 = get(handles.edit56, 'String');
b = str2double(str1);
str1 = get(handles.edit57, 'String');
perc = str2double(str1);
imshow(gussian_noise( img,a,b,perc));


function Erosion_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit20, 'String');
row = str2double(str1);
str1 = get(handles.edit21, 'String');
column = str2double(str1);
SE=ones(column,row);
img = im2bw(img);
imshow(erosion( img,SE ));



function edit20_Callback(hObject, eventdata, handles)
function edit20_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit21_Callback(hObject, eventdata, handles)
function edit21_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in dilation.
function dilation_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit22, 'String');
row = str2double(str1);
str1 = get(handles.edit23, 'String');
column = str2double(str1);
SE=ones(column,row);
img = im2bw(img);
imshow(dilation( img,SE ));



function edit22_Callback(hObject, eventdata, handles)
% hObject    handle to edit22 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit22 as text
%        str2double(get(hObject,'String')) returns contents of edit22 as a double


% --- Executes during object creation, after setting all properties.
function edit22_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit22 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit23_Callback(hObject, eventdata, handles)


function edit23_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit23 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in Opening.
function Opening_Callback(hObject, eventdata, handles)
% hObject    handle to Opening (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit24, 'String');
row = str2double(str1);
str1 = get(handles.edit25, 'String');
column = str2double(str1);
SE=ones(column,row);
img = im2bw(img);
imshow(opening( img,SE ));



function edit24_Callback(hObject, eventdata, handles)
% hObject    handle to edit24 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit24 as text
%        str2double(get(hObject,'String')) returns contents of edit24 as a double


% --- Executes during object creation, after setting all properties.
function edit24_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit24 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit25_Callback(hObject, eventdata, handles)
% hObject    handle to edit25 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit25 as text
%        str2double(get(hObject,'String')) returns contents of edit25 as a double


% --- Executes during object creation, after setting all properties.
function edit25_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit25 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in Colsing.
function Colsing_Callback(hObject, eventdata, handles)
% hObject    handle to Colsing (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit26, 'String');
row = str2double(str1);
str1 = get(handles.edit27, 'String');
column = str2double(str1);
SE=ones(column,row);
img = im2bw(img);
imshow(closing( img,SE ));



function edit26_Callback(hObject, eventdata, handles)
% hObject    handle to edit26 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit26 as text
%        str2double(get(hObject,'String')) returns contents of edit26 as a double


% --- Executes during object creation, after setting all properties.
function edit26_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit26 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit27_Callback(hObject, eventdata, handles)
% hObject    handle to edit27 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit27 as text
%        str2double(get(hObject,'String')) returns contents of edit27 as a double


% --- Executes during object creation, after setting all properties.
function edit27_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit27 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in boundary_extraction.
function boundary_extraction_Callback(hObject, eventdata, handles)
% hObject    handle to boundary_extraction (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit28, 'String');
row = str2double(str1);
str1 = get(handles.edit29, 'String');
column = str2double(str1);
SE=ones(column,row);
img = im2bw(img);
imshow(boundary_extraction( img,SE ));



function edit28_Callback(hObject, eventdata, handles)
% hObject    handle to edit28 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit28 as text
%        str2double(get(hObject,'String')) returns contents of edit28 as a double


% --- Executes during object creation, after setting all properties.
function edit28_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit28 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit29_Callback(hObject, eventdata, handles)
% hObject    handle to edit29 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit29 as text
%        str2double(get(hObject,'String')) returns contents of edit29 as a double


% --- Executes during object creation, after setting all properties.
function edit29_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit29 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function mean_Threshold_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit30, 'String');
size = str2double(str1);
imshow(meanAdaptiveThreshold(img, size,5));



function edit30_Callback(hObject, eventdata, handles)
% hObject    handle to edit30 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit30 as text
%        str2double(get(hObject,'String')) returns contents of edit30 as a double


% --- Executes during object creation, after setting all properties.
function edit30_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit30 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton33.
function pushbutton33_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton33 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
imshow(RGBTOGRAY( img,1));


% --- Executes on button press in pushbutton34.
function pushbutton34_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton34 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
imshow(RGBTOBINARY( img));


% --- Executes on button press in pushbutton35.
function pushbutton35_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton35 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
imshow(MyCorrelation(img));


% --- Executes on button press in pushbutton36.
function pushbutton36_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton36 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit38, 'String');
mh = str2double(str1);
str1 = get(handles.edit39, 'String');
mw = str2double(str1);
imshow(meanFilter(img, mh, mw));

% --- Executes on button press in pushbutton37.
function pushbutton37_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton37 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit40, 'String');
mh = str2double(str1);
str1 = get(handles.edit41, 'String');
mw = str2double(str1);
imshow(weighted(img, mh, mw));

% --- Executes on button press in pushbutton38.
function pushbutton38_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton38 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit42, 'String');
mh = str2double(str1);
str1 = get(handles.edit43, 'String');
mw = str2double(str1);
imshow(minn(img, mh, mw));

% --- Executes on button press in pushbutton39.
function pushbutton39_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit44, 'String');
mh = str2double(str1);
str1 = get(handles.edit45, 'String');
mw = str2double(str1);
imshow(maxX(img, mh, mw));
function pushbutton40_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit46, 'String');
mh = str2double(str1);
str1 = get(handles.edit47, 'String');
mw = str2double(str1);
imshow(medianFilter(img, mh, mw));
function pushbutton41_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit48, 'String');
mh = str2double(str1);
str1 = get(handles.edit49, 'String');
mw = str2double(str1);
imshow(midpoint(img, mh, mw));
function edit38_Callback(hObject, eventdata, handles)
% hObject    handle to edit38 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit38 as text
%        str2double(get(hObject,'String')) returns contents of edit38 as a double


% --- Executes during object creation, after setting all properties.
function edit38_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit38 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit39_Callback(hObject, eventdata, handles)
% hObject    handle to edit39 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit39 as text
%        str2double(get(hObject,'String')) returns contents of edit39 as a double


% --- Executes during object creation, after setting all properties.
function edit39_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit39 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit40_Callback(hObject, eventdata, handles)
% hObject    handle to edit40 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit40 as text
%        str2double(get(hObject,'String')) returns contents of edit40 as a double


% --- Executes during object creation, after setting all properties.
function edit40_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit40 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit41_Callback(hObject, eventdata, handles)
% hObject    handle to edit41 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit41 as text
%        str2double(get(hObject,'String')) returns contents of edit41 as a double


% --- Executes during object creation, after setting all properties.
function edit41_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit41 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit42_Callback(hObject, eventdata, handles)
% hObject    handle to edit42 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit42 as text
%        str2double(get(hObject,'String')) returns contents of edit42 as a double


% --- Executes during object creation, after setting all properties.
function edit42_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit42 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit43_Callback(hObject, eventdata, handles)
% hObject    handle to edit43 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit43 as text
%        str2double(get(hObject,'String')) returns contents of edit43 as a double


% --- Executes during object creation, after setting all properties.
function edit43_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit43 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit44_Callback(hObject, eventdata, handles)
% hObject    handle to edit44 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit44 as text
%        str2double(get(hObject,'String')) returns contents of edit44 as a double


% --- Executes during object creation, after setting all properties.
function edit44_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit44 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit45_Callback(hObject, eventdata, handles)
% hObject    handle to edit45 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit45 as text
%        str2double(get(hObject,'String')) returns contents of edit45 as a double


% --- Executes during object creation, after setting all properties.
function edit45_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit45 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit46_Callback(hObject, eventdata, handles)
% hObject    handle to edit46 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit46 as text
%        str2double(get(hObject,'String')) returns contents of edit46 as a double


% --- Executes during object creation, after setting all properties.
function edit46_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit46 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit47_Callback(hObject, eventdata, handles)
% hObject    handle to edit47 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit47 as text
%        str2double(get(hObject,'String')) returns contents of edit47 as a double


% --- Executes during object creation, after setting all properties.
function edit47_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit47 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit48_Callback(hObject, eventdata, handles)
% hObject    handle to edit48 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit48 as text
%        str2double(get(hObject,'String')) returns contents of edit48 as a double


% --- Executes during object creation, after setting all properties.
function edit48_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit48 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit49_Callback(hObject, eventdata, handles)
% hObject    handle to edit49 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit49 as text
%        str2double(get(hObject,'String')) returns contents of edit49 as a double


% --- Executes during object creation, after setting all properties.
function edit49_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit49 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton42.
function pushbutton42_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton42 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);

F = fft2(img);
F = fftshift(F);
imshow(F);
% --- Executes on button press in pushbutton43.
function pushbutton43_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton43 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
F = ifftshift(img);
F = ifft2(F);
imshow(F);


% --- Executes on button press in pushbutton44.
function pushbutton44_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton44 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit50, 'String');
a = str2double(str1);
str1 = get(handles.edit51, 'String');
b = str2double(str1);
imshow(rayleigh_noise(img, a, b));


function edit50_Callback(hObject, eventdata, handles)
% hObject    handle to edit50 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit50 as text
%        str2double(get(hObject,'String')) returns contents of edit50 as a double


% --- Executes during object creation, after setting all properties.
function edit50_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit50 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit51_Callback(hObject, eventdata, handles)
% hObject    handle to edit51 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit51 as text
%        str2double(get(hObject,'String')) returns contents of edit51 as a double


% --- Executes during object creation, after setting all properties.
function edit51_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function pushbutton45_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit52, 'String');
a = str2double(str1);
str1 = get(handles.edit53, 'String');
b = str2double(str1);
str1 = get(handles.edit54, 'String');
perc = str2double(str1);
imshow(uniform_noise(img, a, b, perc));


function edit52_Callback(hObject, eventdata, handles)

function edit52_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit53_Callback(hObject, eventdata, handles)
function edit53_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit54_Callback(hObject, eventdata, handles)
function edit54_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit55_Callback(hObject, eventdata, handles)
function edit55_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit56_Callback(hObject, eventdata, handles)
function edit56_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit57_Callback(hObject, eventdata, handles)

function edit57_CreateFcn(hObject, eventdata, handles)
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function pushbutton46_Callback(hObject, eventdata, handles)
items = get(handles.popupmenu1, 'String');
idx = get(handles.popupmenu1, 'Value');
selectedimagestring = strtrim(items{idx});
img = imread(selectedimagestring);
str1 = get(handles.edit58, 'String');
windowSize = str2double(str1);

imshow(adaptiveGaussianThreshold(img, windowSize, 5, 5));



function edit58_Callback(hObject, eventdata, handles)
function edit58_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
