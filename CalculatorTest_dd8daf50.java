import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class CalculatorTest_dd8daf50 {

    @Test
    public void testAdd_TwoPositiveNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(5, calculator.add(2, 3));
    }

    @Test
    public void testAdd_TwoNegativeNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(-5, calculator.add(-2, -3));
    }

    @Test
    public void testAdd_PositiveAndNegativeNumber() {
        Calculator calculator = new Calculator();
        assertEquals(-1, calculator.add(2, -3));
    }

    @Test
    public void testAdd_WithZero() {
        Calculator calculator = new Calculator();
        assertEquals(5, calculator.add(5, 0));
    }

    @Test
    public void testAdd_LargeNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(3000000000L, calculator.add(1500000000L, 1500000000L));
    }
}
