test_that("Function error handling", {
  expect_error(FizzBuzz(-5))
  expect_error(FizzBuzz(0))
  expect_error(FizzBuzz(Inf))
})




#expect_equal(output_data[1], "Input must be a non-negative integer greater than 0.")  # Check n < 1 error
#expect_equal(output_data[1], "Input must not be an infinite number.")  # Check n = Inf error
