#' Fizz Buzz Game .
#'
#' The goal is to count as high as you can but substitute in the words `Fizz`,
#'`Buzz` or `Fizz-Buzz` depending on the divisors of the number.
#' Specifically, any number evenly divisible by $3$ should be substituted
#' by "Fizz", any number evenly divisible by $5$ substituted by
#' "Buzz", and if the number is divisible by both $3$ and $5$ (i.e. by $15$)
#' substitute "Fizz-Buzz". So a sequence of integers output by
#' your function should look like
#' paragraphs should explain everything you need to know.
#'
#' This is still in the description part of the documentation and and it
#' will be until we see something that indicates a new section.
#'
#' @param n , A numeric value indicating the number of integers to count to.
#'
#' @return A vector containing the sequence of integers from 1 to n,
#' with substitutions for multiples of 3, 5, and 15 as described above.
#'
#' @examples
#' FizzBuzz(15)
#' 1, 2, Fizz, 4, Buzz, Fizz, 7, 8, Fizz, 10, 11, Fizz, 13, 14, Fizz-Buzz
#'
#'@export
FizzBuzz <- function(n){
  if(n < 0) stop("Input must be a non-negative integer.") #stop the function if the input is negative
  if(n == 0) stop('Input must be a non-negative integer greater than 0.') #stop the function if the input is 0'
  if(n == Inf) stop('Input must not be an infinite number.') #stop the function if the input is infinity
  output <- 1:n #defining the object - where the loop will run to
  {for(i in output){
    if(i %% 3 == 0 & i %% 5 == 0) output[i] <- 'Fizz-Buzz' # %% means divisible and get the remainder - so here we are saying if 1 is divisible by three and the remainder is 0
    if(i %% 3 == 0 & i %% 5 != 0) # Probably do the indent to make sure this is clear (if the logical here is satisfied, then the vectorized output will be ...)
      output[i] <- 'Fizz'
    if(i %% 3 != 0 & i %% 5 == 0)
      output[i] <- 'Buzz'
    if(i %% 3 != 0 & i %% 5 != 0)
      output[i] <-  i}
  }
  return(output)
}

