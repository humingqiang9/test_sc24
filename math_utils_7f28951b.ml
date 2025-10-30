(* OCaml模块：封装常用数学函数 *)
module Math = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else -.x

  (* 计算两数的最大值 *)
  let max x y = if x > y then x else y

  (* 计算两数的最小值 *)
  let min x y = if x < y then x else y

  (* 计算幂次方 *)
  let power base exp = base ** exp

  (* 计算平方根 *)
  let sqrt x = x ** 0.5

  (* 计算自然对数 *)
  let ln x = log x

  (* 计算以10为底的对数 *)
  let log10 x = log10 x

  (* 计算正弦值 *)
  let sin x = sin x

  (* 计算余弦值 *)
  let cos x = cos x

  (* 计算正切值 *)
  let tan x = tan x

  (* 计算阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    fact 1 n

  (* 计算两点之间的距离 *)
  let distance x1 y1 x2 y2 = sqrt ((x2 -. x1) ** 2. +. (y2 -. y1) ** 2.)

  (* 将角度从度转换为弧度 *)
  let deg_to_rad deg = deg *. (3.14159265358979323846 /. 180.0)

  (* 将角度从弧度转换为度 *)
  let rad_to_deg rad = rad *. (180.0 /. 3.14159265358979323846)
end