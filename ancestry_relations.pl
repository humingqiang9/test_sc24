% 定义父关系的基本事实
parent(john, mary).
parent(john, steve).
parent(mary, lisa).
parent(mary, tom).
parent(steve, ann).
parent(lisa, jack).
parent(tom, sarah).

% 定义祖父母关系的规则
% X 是 Z 的祖父母，如果 X 是 Y 的父母，且 Y 是 Z 的父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖孙关系的规则（更通用的祖先关系）
% X 是 Z 的祖先，如果 X 是 Z 的直接父母
ancestor(X, Z) :- parent(X, Z).

% X 是 Z 的祖先，如果 X 是 Y 的祖先，且 Y 是 Z 的父母
ancestor(X, Z) :- ancestor(X, Y), parent(Y, Z).

% 定义祖父关系（仅限男性）
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系（仅限女性）
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义性别的基本事实
male(john).
male(steve).
male(tom).
male(jack).

female(mary).
female(ann).
female(lisa).
female(sarah).

% 测试查询示例
% ?- grandparent(john, lisa).  % 应该返回 true
% ?- grandparent(mary, jack).  % 应该返回 true
% ?- ancestor(john, jack).     % 应该返回 true