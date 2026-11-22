
<img src="../attach/img/algo-kd-tree-split.webp" width=700>

## 数据结构

```cpp
template <size_t K>
class KDTree {

public:
    using Point = std::array<double, K>;

    explicit KDTree(vector<Point> points);

    // Return the closest point by Euclidean distance, or nullopt if empty.
    optional<Point> nearest(const Point& query) const;

    // Return all points inside the inclusive axis-aligned box.
    vector<Point> range_search(const Point& lower, const Point& upper) const;

private:
    struct Node {
        Point point;       // Data point stored at this node.
        size_t axis;  // Split dimension, from 0 to K - 1.

        // Equal split coordinates may occur in either subtree.
        unique_ptr<Node> left;   // Coordinates <= point[axis].
        unique_ptr<Node> right;  // Coordinates >= point[axis].
    };

    // Build from the half-open range [first, last), using depth % K as the axis.
    static unique_ptr<Node> build(vector<Point>& points,
                                       size_t first,
                                       size_t last,
                                       size_t depth);

    unique_ptr<Node> root_;  // Null when the tree is empty.
};
```

## 构造方式

Input: $n$ points with k dimensions

Build a balanced tree by selecting a median at each step:
1. Compute the variance along each dimensions. 
    choose dimension $r$ with the largest variance as the root's splitting axis
2. Sort the current points by dimension $r$. Select the point at index $i = floor(n/2)$ as the node.
3. Assign points before $i$ to the left subtree ant points after $i$ to the right subtree
4. Set $r = (r+1)\mod k$ [^1]. Repeat setps 2~4 for each subtree until no points remain

[^1]: 这是一种简化办法，也可以每个子区域重新按方差划分。再完全划分后停止，同一维度被划分多次。


## 应用

### 寻找最近邻 (nearest)

假设 KD 树大致平衡, 高度约为 $O(\log_2 n)$

$n$ 个 $k$ 维度点，时间复杂度通常接近 $O(k \log n)$ 

暴力搜索：$O(k n)$

### 矩形范围搜索 (range_search)

时间复杂度界接近 $O(n^{1-1/k}+m)$

暴力搜索: $O(k n +m)$, $m$ 是范围查询需要返回的点数。
