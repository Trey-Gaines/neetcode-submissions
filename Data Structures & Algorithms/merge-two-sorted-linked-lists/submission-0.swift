/**
 * Definition for singly-linked list.
 * class ListNode {
 *     var val: Int
 *     var next: ListNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.next = nil
 *     }
 * }
 */

class Solution {
    func mergeTwoLists(_ list1: ListNode?, _ list2: ListNode?) -> ListNode? {
        guard let listA = list1, let listB = list2 else {
            if let listA = list1 { 
                return listA
            } else { return list2 }
        }
        let ansHead = listA.val < listB.val ? listA : listB
        var sideA = ansHead, sideB = listA.val >= listB.val ? listA : listB
        while true {
            if let sideANext = sideA.next {
                if sideANext.val < sideB.val {
                    sideA = sideANext
                } else {
                    let sideBNext = sideB.next
                    sideB.next = sideANext
                    sideA.next = sideB 
                    if let next = sideA.next, let nextB = sideBNext {
                        sideA = next
                        sideB = nextB
                    } else { break }
                }
            } else { sideA.next = sideB; break }
        }; return ansHead
    }
}
