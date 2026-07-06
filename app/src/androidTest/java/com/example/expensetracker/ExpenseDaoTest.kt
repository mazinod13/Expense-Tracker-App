package com.example.expensetracker

import androidx.room.Room
import androidx.test.core.app.ApplicationProvider
import androidx.test.ext.junit.runners.AndroidJUnit4
import com.example.expensetracker.data.Expense
import com.example.expensetracker.data.ExpenseDao
import com.example.expensetracker.data.ExpenseDatabase
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.runBlocking
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith

/**
 * Instrumented test — runs on an emulator or a real device because it uses
 * the real Room database engine.
 * In Android Studio: right-click > Run (an emulator/device must be connected).
 * From terminal:  ./gradlew connectedAndroidTest
 */
@RunWith(AndroidJUnit4::class)
class ExpenseDaoTest {

    private lateinit var db: ExpenseDatabase
    private lateinit var dao: ExpenseDao

    @Before
    fun setup() {
        // In-memory DB: wiped when the test process ends, so tests stay isolated.
        db = Room.inMemoryDatabaseBuilder(
            ApplicationProvider.getApplicationContext(),
            ExpenseDatabase::class.java
        ).build()
        dao = db.expenseDao()
    }

    @After
    fun teardown() = db.close()

    @Test
    fun insert_thenRead_returnsTheExpense() = runBlocking {
        dao.insert(Expense(title = "Coffee", amount = 3.5, category = "Food", timestamp = 1L))

        val all = dao.getAll().first()

        assertEquals(1, all.size)
        assertEquals("Coffee", all[0].title)
        assertEquals(3.5, all[0].amount, 0.001)
    }

    @Test
    fun delete_removesTheExpense() = runBlocking {
        dao.insert(Expense(title = "Bus", amount = 2.0, category = "Travel", timestamp = 1L))
        val inserted = dao.getAll().first().first()

        dao.delete(inserted)

        assertEquals(0, dao.getAll().first().size)
    }
}
