package com.example.expensetracker.data

/**
 * Pure calculation helpers with no Android dependencies, so they can be
 * covered by fast JVM unit tests.
 */
object ExpenseCalculator {

    fun total(expenses: List<Expense>): Double =
        expenses.sumOf { it.amount }

    fun byCategory(expenses: List<Expense>): Map<String, Double> =
        expenses.groupBy { it.category }
            .mapValues { (_, items) -> items.sumOf { it.amount } }
}
