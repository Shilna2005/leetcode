class Solution(object):
    def containsDuplicate(self, nums):
        """
        :type nums: List[int]
        :rtype: bool
        """
        a=set(nums)
        if len(nums) != len(a):
            return True
        else:
            return False  