package com.example.expensetracker

import com.example.expensetracker.data.Expense
import com.example.expensetracker.data.ExpenseCalculator
import org.junit.Assert.assertEquals
import org.junit.Test

/**
 * Fast unit tests. Run on your computer's JVM — no emulator needed.
 * In Android Studio: right-click this file > Run.
 * From terminal:  ./gradlew test
 */
class ExpenseCalculatorTest {

    private fun expense(amount: Double, category: String = "Misc") =
        Expense(title = "x", amount = amount, category = category, timestamp = 0L)

    @Test
    fun total_sumsAllAmounts() {
        val list = listOf(expense(10.0), expense(5.5), expense(4.5))
        assertEquals(20.0, ExpenseCalculator.total(list), 0.001)
    }

    @Test
    fun total_ofEmptyList_isZero() {
        assertEquals(0.0, ExpenseCalculator.total(emptyList()), 0.001)
    }

    @Test
    fun byCategory_groupsAndSums() {
        val list = listOf(
            expense(10.0, "Food"),
            expense(5.0, "Food"),
            expense(20.0, "Travel")
        )
        val result = ExpenseCalculator.byCategory(list)
        assertEquals(15.0, result["Food"]!!, 0.001)
        assertEquals(20.0, result["Travel"]!!, 0.001)
    }
}
