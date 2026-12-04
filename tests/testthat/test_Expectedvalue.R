test_that("Output contains expected values", {
  # Create a sample input data frame
  input_data <- 15
  # Call the function to get the output
  output_data <- FizzBuzz(input_data)  # Replace 'your_function' with the actual function name
  # Check that the output contains expected values
  expect_equal(output_data[3], "Fizz")  # Check that the third element is "Fizz"
  expect_equal(output_data[5], "Buzz")  # Check that the fifth element is "Buzz"
  expect_equal(output_data[15], "Fizz-Buzz")  # Check that the fifteenth element is "Fizz-Buzz"
})
