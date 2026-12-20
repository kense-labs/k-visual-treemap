namespace visual_treemap_core;

fn split_len(total: i64, wa: i64, wsum: i64) -> i64 {
    return (total * wa) / wsum;
}
