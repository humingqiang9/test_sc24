% 示例查询文件，演示如何使用祖孙关系规则

% 加载祖孙关系规则
['ancestor_relations.pl'].

% 示例查询：
% ?- grandparent(john, alice).  % 约翰是爱丽丝的祖父母吗？
% ?- grandparent(X, sarah).     % 谁是莎拉的祖父母？
% ?- grandchild(sarah, X).      % 莎拉是谁的孙子/孙女？
% ?- ancestor(john, sarah).     % 约翰是莎拉的祖先吗？