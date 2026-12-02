%函数ShowCscan
%参数 spt文件，spt文件头
%功能读取SPT文件图像数据



function[Cscan]=ShowCscan(fid,SptHead)   %定义一个函数里面是两个变量  这个SptHead指的是Spt文件名？？？？

%判断句柄以及输入参数个数是否正确  每个对象都有一个数字来标识  指针


if (nargin <2 | fid <=0 )           %判断输入变量个数的函数
    SptHead = '文件出错';           %fid用于存储文件的句柄值     
    return;
end



%
status=fseek(fid,100,'bof') ;  

% fseek更改当前文件（fid）指针，使它指向100的位置 其实也就是终点位置，'bof' /（-1） 表示从文件开始偏移。

iLine=cell2mat(SptHead(2,5));  

%把一个由多个矩阵构成的元胞数组转换成一个矩阵  cell2mat函数括号里面是元胞数组名   这个2，5表示什么意思？？？？？？？？？？？？？？？？ 

iCol=cell2mat(SptHead(2,6));


A=zeros(iCol,iLine);    %生成零矩阵

 
a=iLine*iCol;         %矩阵与矩阵相乘


for n=1:a
    [xyz]=fread(fid,[1,3],'float');    %  A = fread(fileID,sizeA,precision)
    [vp]=fread(fid,[1,2],'int');        % 整数型
%     [d]=fread(fid,1,'double'); 
    A(n)=vp(1);
end
 Cscan=A.';
end