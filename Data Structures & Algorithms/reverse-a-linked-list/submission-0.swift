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
    func reverseList(_ head: ListNode?) -> ListNode? {
        solutionOne(head)
    }

    func solutionOne(_ head : ListNode?) -> ListNode? {
        var curr = head, prev: ListNode?

        while curr != nil {
            let next = curr?.next
            curr?.next = prev
            prev = curr
            curr = next
        }

        return prev
    }
}

extension ListNode? {
    func printAll() {
        var curr = self
        while curr != nil { 
            print(curr?.val ?? "End")
            curr = curr?.next
        } 
    }
}
