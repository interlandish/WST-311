options obs=100; /* cap input rows for the captured run */

/* write a small tab-delimited stand-in for CFCS.csv */
filename mock "cfcs_mock.txt";
data _null_;
  file mock dlm='09'x;
  put 'Q1' '09'x 'Q2' '09'x 'Q3' '09'x 'Q4' '09'x 'Q5' '09'x 'Q6' '09'x 'Q7' '09'x 'Q8' '09'x 'Q9' '09'x 'Q10' '09'x 'Q11' '09'x 'Q12' '09'x 'accuracy' '09'x 'age' '09'x 'country' '09'x 'gender';
  array q{12};
  do r = 1 to 20;
    do i = 1 to 12; q{i} = 1 + mod(r + i, 5); end;
    if r = 4 then q{3} = 0;
    accuracy = 50 + 3*r;
    age = 18 + 2*r;
    if r = 9 then age = 95;
    country = 1 + mod(r, 3);
    gender = 1 + mod(r, 2);
    put q1 q2 q3 q4 q5 q6 q7 q8 q9 q10 q11 q12 accuracy age country gender;
  end;
run;
