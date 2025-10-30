class Solution {
    public int xorAfterQueries(int[] nums, int[][] queries) {
        int n = nums.length;
        int MOD = 1000000007;
        int ans = 0;
        for (int[] q : queries) {
            int l = q[0], r = q[1], skip = q[2], val = q[3];
            while(l <= r) {
                nums[l] = (int)(((long)nums[l] * val) % MOD);
                l += skip;
            } 
        }
        for (int x : nums)  ans = ans ^ x;
        return ans;
    }
}
