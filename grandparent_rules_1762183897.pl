% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖先关系规则
ancestor(X, Y) :- parent(X, Y).  % X是Y的直接父亲，则X是Y的祖先
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).  % 如果X是Z的父亲，且Z是Y的祖先，则X是Y的祖先

% 定义祖孙关系规则（祖父或祖母与孙子或孙女的关系）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义更广泛的祖孙关系（祖先与后代的关系，不只是隔一代）
% 这个规则定义的是祖孙关系（至少隔一代）
descendant(X, Y) :- parent(Y, X).
descendant(X, Y) :- parent(Y, Z), descendant(X, Z).

% 通过祖先关系判断祖孙关系
% 如果X是Y的祖先且X不等于Y，则存在祖孙关系（X是长辈，Y是晚辈）
% 这里定义祖孙关系为：祖父母、曾祖父母等与孙辈、曾孙辈等的关系
is_ancestor_descendant(X, Y) :- ancestor(X, Y), X \= Y.

% 具体的祖孙关系查询规则
% 祖父/祖母 -> 孙子/孙女（隔一代）
grandchild(X, Y) :- grandparent(Y, X).

% 祖父/祖母 -> 曾孙/曾孙女（隔两代）
greatgrandparent(X, Z) :- parent(X, Y), grandparent(Y, Z).
greatgrandchild(X, Y) :- greatgrandparent(Y, X).