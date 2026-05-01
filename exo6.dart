void findPairs(List<int> nums, int sum) {
  Set<int> seen = {};
  List<List<int>> result = [];

  for (int num in nums) {
    int complement = sum - num;

    if (seen.contains(complement)) {
      result.add([complement, num]);
    }

    seen.add(num);
  }

  print(result);
}

void main() {
  List<int> nums = [2, 4, 6, 3, 1, 5];
  int sum = 7;

  findPairs(nums, sum);
}
