# Collection Semantics（V0.5.0-beta）

## 1. 范围

本规范定义普通列表的索引、切片和带条件的列表推导。音乐时间、Duration 与 Rhythm 的切片由各自的时间语义定义。

## 2. 索引

```text
P[0]
P[i]
```

- 索引类型：`Int`；其他类型诊断 `type-index`。
- 索引起点：0。
- 越界：`index-out-of-range`；不返回默认值。
- 空列表：`[]` 的任何索引都越界。
- 负索引：不支持，诊断 `index-negative`；不回绕。
- 非列表：诊断 `type-index-not-list`。
- 值语义：返回元素的独立值；列表不可变。
- 类型推导：`[T][Int] -> T`。
- 资源：O(1)。
- 求值：运行期检查边界；常量负索引在 Sema 阶段诊断。

## 3. 切片

```text
P[start:end]
P[:end]
P[start:]
P[:]
```

- 半开区间 `[start, end)`。
- start/end 均为 `Int`；缺省 start=0，缺省 end=length。
- start < 0 或 end < 0：`index-negative`。
- start > end：`index-slice-bounds`。
- start > length：`index-out-of-range`。
- end > length：**clamp 到 length**；不报错。
- 不提供 step/负步长；`P[::-1]` 不支持。
- 结果：新 `[T]`，值语义；`P[:]` 是副本。
- 资源：O(end-start)，结果大小受 1024 上限约束。
- 空切片 `P[1:1]` 合法，结果空列表。

## 4. 类型

- `[T]` 元素类型 `T` 可为 Pitch、Fragment、Int 等。
- 列表字面量必须同元素类型；空列表在无上下文时当前推导为 `[Number]`（已知限制）。
- 不引入嵌套泛型或索引赋值；列表不可变。

## 5. 诊断

| code | 条件 |
| --- | --- |
| `type-index-not-list` | 对非列表取索引 |
| `type-index` | 索引/切片边界不是 Int |
| `index-negative` | 负索引/负边界（常量或运行期） |
| `index-out-of-range` | 索引越界；切片 start 越过长度 |
| `index-slice-bounds` | start > end |
| `parse-expected-rbracket` | 缺 `]` |

## 6. 与音乐时间切片的区别

- 列表切片选择**值序列**；
- 音乐时间切片（Fragment/Rhythm span）必须保持 onset、duration、continuation、MeterMap 语义；
- 二者不共享语法/类型规则，不得把 `P[1:3]` 解释为“第 1 到 3 小节”。

## 7. 实现

- AST：`ExprKind::Index`，index 节点 `args={target,index}`；slice 节点 `text="slice"`，`args={target,start,end}`，end 可缺省。
- Sema：`checkIndex`。
- Lowering：边界检查、切片 clamp、值复制。
- 测试：`tests/test_collections.cpp`。

## 8. 已知限制

- 不支持负索引/步长；
- 空列表元素类型推导为 Number；
- 列表值不可变。追加与拼接见算子规范。
- 切片按值复制，尚无零拷贝优化。

## 9. 带条件的列表推导

```mpl
let ChordTones = for p in Pitches where chordContains(chord("C"), p) { p };
let Parts = for p in ChordTones { note(p, 1/4, 96) };
```

- 输入列表只求值一次。先后访问各元素，条件与循环体共享当前元素绑定。
- `where` 条件必须为 Bool。只有条件为真才求值循环体，两者均接受静态类型检查。
- 结果保留通过条件的元素顺序和重数，元素类型由循环体决定。无元素通过时得到同类型空列表。
- 所有访问计入已有的 8,192 次循环总预算，包括被过滤的元素。列表输入最多 1,024 项。
- 对同一输入的纯条件 `p`、`q`，在各表达式均成功且预算充足时，先应用 `p` 再应用 `q`，与单次应用 `p && q` 得到相同的过滤结果。两种写法可以消耗不同的迭代预算。

## 10. 有界左归约

```mpl
fn step(ps: [Pitch], semitones: Int) -> [Pitch] {
  return append(ps, transposePitch(ps[length(ps) - 1], semitones));
}
fn rebuild(seed: Pitch, intervals: [Int]) -> [Pitch] {
  return fold(intervals, [seed], step);
}
```

- `fold(xs, initial, step)` 先求值输入和初值，再从左向右调用 `step(accumulator, item)`。空输入返回初值。
- `step` 必须是一个已有的二参数函数名，其返回类型与累积值类型相同。函数仍受 Key、Meter 上下文和无递归规则约束。
- 输入最多 1,024 项，每个元素占一次已有的总迭代额度。回调沿用普通函数的调用预算、缓存和追踪。
- 当双方执行成功、使用相同上下文且预算足够时，先归约 `xs`，再从该结果归约 `ys`，与直接归约 `concat(xs, ys)` 得到相同的值。拼接本身也要符合列表上限。
- `transposePitch(p, semitones)` 对单个 Pitch 执行 Int 半音移调。超出 MIDI 0–127 时报告 `pitch-range`。

## 11. 前缀累积

```mpl
fn step(p: Pitch, interval: Int) -> Pitch {
  return transposePitch(p, interval);
}
let Pitches = scan(Intervals, C4, step);
```

- `scan(xs, initial, step)` 与 `fold` 按相同顺序调用同一个二参数函数，并保留每个前缀的累积结果。结果第 0 项是初值，所以空输入返回只包含初值的列表。
- 对有效前缀索引 `i`，在两个求值均成功、上下文一致时，`scan(xs, initial, step)[i]` 等于 `fold(xs[:i], initial, step)`。
- 输出仍受 1,024 项上限约束，输入最多 1,023 项。累积值不能是列表，因为 `scan` 的输出会成为嵌套列表。
- 输入的每个元素消耗一次迭代额度。回调沿用普通函数的验证、缓存和追踪。
