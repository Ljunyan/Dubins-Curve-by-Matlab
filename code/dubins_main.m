clc
clear
set(0,'defaultfigurecolor','w');

%start
x1=2;y1=5;w1=80;
%end
x2=8;y2=-1;w2=0;
%min_radius
r=0.5;

% 求出所有情况的路径长度
RLR_total_distance=RLR(x1,y1,w1,x2,y2,w2,r,0);
LRL_total_distance=LRL(x1,y1,w1,x2,y2,w2,r,0);
RSR_total_distance=RSR(x1,y1,w1,x2,y2,w2,r,0);
LSL_total_distance=LSL(x1,y1,w1,x2,y2,w2,r,0);
LSR_total_distance=LSR(x1,y1,w1,x2,y2,w2,r,0);
RSL_total_distance=RSL(x1,y1,w1,x2,y2,w2,r,0);
disp("------------------------");
% 将上述的数据比较大小，得到最小的
myArray=[RLR_total_distance,LRL_total_distance,RSR_total_distance,LSL_total_distance,LSR_total_distance,RSL_total_distance];

% 找到数组中非零元素的索引
nonZeroIndices = find(myArray ~= 0);

% 找到非零元素中的最小值和对应的索引
minValue = min(myArray(nonZeroIndices));
minIndex = nonZeroIndices(myArray(nonZeroIndices) == minValue);

% 起始和终止的车位线
chewei(x1,y1,w1,0.1);
chewei(x2,y2,w2,0.1);
plot(x1, y1, '.','MarkerSize', 16,"Color",'b');
plot(x2, y2, '.','MarkerSize', 16,"Color",'b');

% 可能会出现相同路径长度的情况，只取第一种
if minIndex(1,1)==1
    RLR(x1,y1,w1,x2,y2,w2,r,1);
    disp('选择的轨迹是：RLR');
elseif minIndex(1,1)==2
    LRL(x1,y1,w1,x2,y2,w2,r,1);
    disp('选择的轨迹是：LRL');
elseif minIndex(1,1)==3
    RSR(x1,y1,w1,x2,y2,w2,r,1);
    disp('选择的轨迹是：RSR');
elseif minIndex(1,1)==4
    LSL(x1,y1,w1,x2,y2,w2,r,1);
    disp('选择的轨迹是：LSL');
elseif minIndex(1,1)==5
    LSR(x1,y1,w1,x2,y2,w2,r,1);
    disp('选择的轨迹是：LSR');
elseif minIndex(1,1)==6
    RSL(x1,y1,w1,x2,y2,w2,r,1);
    disp('选择的轨迹是：RSL');
end