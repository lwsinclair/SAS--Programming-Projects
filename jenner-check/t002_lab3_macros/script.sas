/*************************
Name: Pranav Bhagat
Assignment: Lab 3
*************************/

*** Exercise 1 - macro to find dates where the first of the month falls on a given weekday;

%macro first_d(d=);

	data weekdays;
		holder = 0;

		do year = 1901 to 1910;
			do month = 1 to 12;
				date_one = mdy(month, 1, year); * Date of First;

				if weekday(date_one) = &d then do; * Checking weekday;
					holder = holder + 1;
					output;
				end;
			end;
		end;
		drop year month;
	run;

	proc print data = weekdays;
		format date_one mmddyy10.;
		title "First Day of Month On The Weekday &d";
	run;
%mend first_d;

%first_d(d = 1);
%first_d(d = 7);


*** Exercise 3 - birthday fun macro;

%macro bdayfun(bday = , n = );
	data parties;
		present = today();
		this_year = year(present);
		my_birthday = &bday;

		birthday_d = day(&bday);
		birthday_m = month(&bday);
		birthday_y = year(&bday);

		do yr = this_year to (this_year + &n);
			day_of_week = weekday(mdy(birthday_m, birthday_d, yr));
			second_Friday = nwkdom(2, 6, birthday_m, yr);
			fourth_Friday = nwkdom(4, 6, birthday_m, yr);
			output;
		end;

		drop present this_year birthday_d birthday_m birthday_y;
	run;

	proc print data = parties;
		format my_birthday second_Friday fourth_Friday mmddyy10.;
		title "Birthday Fun for n=&n years";
	run;
%mend bdayfun;

%bdayfun(bday = mdy(1, 11, 1989), n = 5);
