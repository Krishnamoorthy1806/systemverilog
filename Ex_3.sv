//Enumeration datatype
//--> Enum without typedef
module top1();
	enum{CARROT,BRINJOL,ONION,POTATO,TOMATO} veg_e;
	initial begin
		veg_e=ONION;
		$display("Element is %s and it's value is %0d",veg_e.name(),veg_e);
	end
endmodule

//op:-  Element is ONION and it's value is 2

//--> Enum with typedef Ex-1
module top2();
	typedef enum{CARROT,BRINJOL,ONION,POTATO,TOMATO} veg_e;
	veg_e veg1,veg2,veg3;
	initial begin
		veg1=BRINJOL;
		veg2=POTATO;
		veg3=CARROT;
		$display("Element is %s and it's value is %0d",veg1.name(),veg1);
		$display("Element is %s and it's value is %0d",veg2.name(),veg2);
		$display("Element is %s and it's value is %0d",veg3.name(),veg3);
	end
endmodule
/* op:-
# Element is BRINJOL and it's value is 1
# Element is POTATO and it's value is 3
# Element is CARROT and it's value is 0 */

//--> Enum with typedef Ex-2
module top3();
	typedef enum{CARROT,BRINJOL,ONION,POTATO,TOMATO} veg_e;
	typedef enum logic[3:0]{SWEET=3,TANGY=6,SOUR,SALTY} taste_e;
	veg_e veg;
	taste_e taste;
	initial begin
		for(int i=0;i<5;i=i+1)begin
			$display("Element is %s and its value is %0d",veg.name(),veg);
			veg=veg.next();
		end
		taste=TANGY;
		$display("Element is %s and its value is %0d",taste.name(),taste);
	end
endmodule
/*op:-
# Element is CARROT and its value is 0
# Element is BRINJOL and its value is 1
# Element is ONION and its value is 2
# Element is POTATO and its value is 3
# Element is TOMATO and its value is 4
# Element is TANGY and its value is 6
*/
//--> Enumerated range
module top4();
	typedef enum{STREET[3:7]} street_e;
	street_e street;
	initial begin
		$display("Element is %s and it's value is %0d",street.name(),street);
		street=STREET5;
		$display("Element is %s and it's value is %0d",street.name(),street);
	end
endmodule
/* op:-
# Element is STREET3 and it's value is 0
# Element is STREET5 and it's value is 2
*/

//-->Enumerated Methods
module top5();
	typedef enum bit[2:0]{SUNDAY,MONDAY,TUESDAY,WEDNESDAY,THURSDAY,FRIDAY,SATURDAY} week_e;
	week_e week;
	initial begin
	//-->Method 1
	/*	week=week.first();
		$display("First element is %s and it's value is %0d",week.name(),week);
		week=week.last();
		$display("Last element is %s and it's value is %0d",week.name(),week);
		week=WEDNESDAY;
		week=week.next();
		$display("Next element is %s and it's value is %0d",week.name(),week);
		$display("Current element is %s and it's value is %0d",week.name(),week);
		week=week.prev();
		$display("Previous element is %s and it's value is %0d",week.name(),week);  */
			//-->Method 2
		$display("First element is %s and it's value is %0d",week.first().name(),week.first());
		$display("Last element is %s and it's value is %0d",week.last().name(),week.last());
		week=WEDNESDAY;
		$display("Next element is %s and it's value is %0d",week.next().name(),week.next());
		$display("Current element is %s and it's value is %0d",week.name(),week);
		$display("Previous element is %s and it's value is %0d",week.prev().name(),week.prev());


	end
endmodule
/*op:-
-->Type 1:-
# First element is SUNDAY and it's value is 0
# Last element is SATURDAY and it's value is 6
# Next element is THURSDAY and it's value is 4
# Current element is THURSDAY and it's value is 4
# Previous element is WEDNESDAY and it's value is 3

-->Type 2:-
# First element is SUNDAY and it's value is 0
# Last element is SATURDAY and it's value is 6
# Next element is THURSDAY and it's value is 4
# Current element is WEDNESDAY and it's value is 3
# Previous element is TUESDAY and it's value is 2
*/
