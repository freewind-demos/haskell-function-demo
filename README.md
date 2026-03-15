# Haskell 函数定义演示

## 启动和使用

```bash
ghc -o function_demo Main.hs
./function_demo
```

或直接运行：

```bash
runhaskell Main.hs
```

## 代码说明

### 基本函数定义
```haskell
add :: Int -> Int -> Int
add x y = x + y
```
- `::` 用于声明类型签名
- `Int -> Int -> Int` 表示接受两个 Int 参数，返回 Int
- Haskell 中函数默认返回最后一个表达式的值

### Guard 语句
```haskell
absVal :: Int -> Int
absVal n
    | n < 0     = -n
    | otherwise = n
```
- 使用 `|` 符号定义多个条件分支
- `otherwise` 是默认分支

### Where 子句
```haskell
calc :: Double -> Double -> Double
calc x y = result
  where
    result = (x + y) * 2
```
- `where` 用于定义局部绑定

### Curried 函数
```haskell
add10 = add 10
```
- 部分应用函数，创建新函数

### 高阶函数
- `map`: 对列表每个元素应用函数
- `filter`: 过滤满足条件的元素
- `foldl/foldr`: 折叠列表

### Lambda 表达式
```haskell
\x -> x * x
```
- 匿名函数

### 函数组合
```haskell
(negate . abs)
```
- 使用 `.` 组合多个函数

## 简介

Haskell 是一种纯函数式编程语言，函数是一等公民，可以作为参数传递、返回值和组合使用。
