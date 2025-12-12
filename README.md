# 图形搜索法完成汽车底盘机器人移库

本目录包含用于仿真“基于图形搜索法的汽车底盘机器人移库”的 MATLAB 实现代码与示例。代码侧重于基于 Dubins 路径与简单车辆运动学模型的路径生成与轨迹仿真。

## 项目目标
- 使用 Dubins 路径理论求解在有最小转弯半径约束下的最短可行路径。
- 基于简化汽车底盘运动学对路径进行参数化与仿真，验证移库/泊车策略。

## 目录结构
- `dubins/`：实现 Dubins 路径计算和车辆模型的 MATLAB 脚本与函数。
  - `dubins_main.m`：主示例脚本，演示路径计算与可视化。
  - `LSL.m`, `LSR.m`, `RSL.m`, `RSR.m`, `RLR.m`, `LRL.m`：六类 Dubins 路径候选的实现。
  - `carmodel.m`：车辆运动学模型与轨迹仿真函数。
  - 其余辅助脚本：`chewei.m`, `radr.m` 等用于特定计算或示例演示。

## 使用说明
1. 指定起点 `(x0,y0,theta0)` 和终点 `(x1,y1,theta1)` 及转弯半径 `rho`。
2. 计算 6 种 Dubins 候选路径（`LSL/LSR/RSL/RSR/RLR/LRL`），比较长度并选择最短路径。
3. 将选中路径通过 `carmodel.m` 参数化为时间序列并仿真车辆运动。
4. 使用绘图函数可视化路径与车辆轨迹以便验证和分析。

## 示例参数
以下为常用起止参数示例（请在 `dubins_main.m` 中使用相应变量名）：

	% 起点
	x0 = 0; y0 = 0; th0 = 0;
	% 终点
	x1 = 10; y1 = 8; th1 = pi/3;
	% 最小转弯半径
	rho = 1.5;

	% 调用示例（请参考具体脚本中的函数名）
	% [path, length] = compute_dubins(x0,y0,th0,x1,y1,th1,rho);

## 参考
- https://blog.csdn.net/weixin_42301220/article/details/125493646?ops_request_misc=&request_id=&biz_id=102&utm_term=dubins&utm_medium=distribute.pc_search_result.none-task-blog-2~all~sobaiduweb~default-0-125493646.142^v102^pc_search_result_base3&spm=1018.2226.3001.4187

- https://blog.csdn.net/weixin_42301220/article/details/125328823?ops_request_misc=elastic_search_misc&request_id=9b2111212edb2188b43a29ad001116cb&biz_id=0&utm_medium=distribute.pc_search_result.none-task-blog-2~all~top_positive~default-1-125328823-null-null.142^v102^pc_search_result_base3&utm_term=dubins&spm=1018.2226.3001.4187

## **效果图**

下面展示了本项目在计算六类 Dubins 路径候选（`LSL`, `LSR`, `RSL`, `RSR`, `RLR`, `LRL`）时得到的示例效果图。

<table>
	<tr>
		<td align="center">LSL<br><img src="images/LSL.png" alt="LSL" width="300"></td>
		<td align="center">LSR<br><img src="images/LSR.png" alt="LSR" width="300"></td>
		<td align="center">RSL<br><img src="images/RSL.png" alt="RSL" width="300"></td>
	</tr>
	<tr>
		<td align="center">RSR<br><img src="images/RSR.png" alt="RSR" width="300"></td>
		<td align="center">RLR<br><img src="images/RLR.png" alt="RLR" width="300"></td>
		<td align="center">LRL<br><img src="images/LRL.png" alt="LRL" width="300"></td>
	</tr>
</table>
