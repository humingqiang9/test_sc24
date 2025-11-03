% 定义父子关系的基本事实
parent(john, mary).
parent(john, bob).
parent(mary, alice).
parent(mary, tom).
parent(bob, lisa).
parent(bob, jack).
parent(alice, sarah).
parent(tom, dave).

% 定义祖父母关系规则
% 如果X是Y的父母，且Y是Z的父母，则X是Z的祖父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖先关系（更通用的关系，包括祖父母、曾祖父母等）
% X是Y的直接父母，则X是Y的祖先
ancestor(X, Y) :- parent(X, Y).
% 如果X是Z的父母，且Z是Y的祖先，则X是Y的祖先
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% 定义孙子/孙女关系（祖父母关系的反向）
grandchild(Z, X) :- grandparent(X, Z).

% 定义曾祖父母关系（隔两代的祖先关系）
greatgrandparent(X, Z) :- parent(X, Y), grandparent(Y, Z).