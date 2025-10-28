function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 解向量
%   info - 求解信息结构体
%     info.success - 求解是否成功
%     info.message - 求解状态信息
%     info.rank - 矩阵A的秩
%     info.condition - 矩阵A的条件数

    % 初始化信息结构体
    info.success = false;
    info.message = '';
    info.rank = rank(A);
    info.condition = cond(A);
    
    % 检查矩阵维度是否匹配
    if size(A, 2) ~= length(b)
        info.message = '系数矩阵A的列数必须与常数向量b的长度相同';
        x = [];
        return;
    end
    
    % 检查是否有解
    Ab = [A, b];  % 增广矩阵
    rank_Ab = rank(Ab);
    
    if info.rank ~= rank_Ab
        info.message = '线性方程组无解（系数矩阵和增广矩阵的秩不相等）';
        x = [];
        return;
    elseif info.rank < size(A, 2)
        info.message = '线性方程组有无穷多解（系数矩阵不满秩）';
        % 返回一个特解
        x = A \ b;
        info.success = true;
    else
        % 唯一解的情况
        if size(A, 1) == size(A, 2)  % 方阵
            % 检查矩阵是否接近奇异
            if info.condition > 1e12
                info.message = '警告：矩阵接近奇异，解可能不准确';
            end
            x = A \ b;
        else
            % 非方阵，使用最小二乘解
            x = A \ b;
        end
        info.success = true;
        if isempty(info.message)
            info.message = '求解成功';
        end
    end
end

% 示例用法函数
function example_usage()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 简单的3x3系统
    fprintf('\n示例1: 3x3线性方程组\n');
    A1 = [2, 1, 1; 
          1, 3, 2; 
          1, 0, 0];
    b1 = [4; 5; 1];
    
    [x1, info1] = solve_linear_system(A1, b1);
    fprintf('系数矩阵 A:\n');
    disp(A1);
    fprintf('常数向量 b:\n');
    disp(b1);
    fprintf('解 x:\n');
    disp(x1);
    fprintf('信息: %s\n', info1.message);
    
    % 示例2: 奇异矩阵（无唯一解）
    fprintf('\n示例2: 奇异矩阵\n');
    A2 = [1, 2; 2, 4];  % 第二行是第一行的倍数
    b2 = [3; 6];
    
    [x2, info2] = solve_linear_system(A2, b2);
    fprintf('系数矩阵 A:\n');
    disp(A2);
    fprintf('常数向量 b:\n');
    disp(b2);
    fprintf('解 x:\n');
    disp(x2);
    fprintf('信息: %s\n', info2.message);
    
    % 示例3: 超定系统（最小二乘解）
    fprintf('\n示例3: 超定系统（最小二乘解）\n');
    A3 = [1, 1; 
          1, 2; 
          1, 3; 
          1, 4];  % 4x2矩阵
    b3 = [2; 3; 5; 7];
    
    [x3, info3] = solve_linear_system(A3, b3);
    fprintf('系数矩阵 A:\n');
    disp(A3);
    fprintf('常数向量 b:\n');
    disp(b3);
    fprintf('解 x (最小二乘解):\n');
    disp(x3);
    fprintf('信息: %s\n', info3.message);
end