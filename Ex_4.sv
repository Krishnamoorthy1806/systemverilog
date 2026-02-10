//-->Example of structure and union 
//-->structure without typedef
module top1();
	struct {string name;
			int roll_no;
			int mark;} student_detail;
	initial begin
		student_detail.name="Krishnamoorthy";
		student_detail.roll_no=58;
		student_detail.mark=450;
		$display("Student Details:%p",student_detail);
		$display("Student Details: Name=%s roll_no=%0d mark=%0d",student_detail.name,student_detail.roll_no,student_detail.mark);
	end
endmodule

/* op:-
# Student Details:'{name:"Krishnamoorthy", roll_no:58, mark:450}
# Student Details: Name=Krishnamoorthy roll_no=58 mark=450
*/

//-->structure with typedef
module top2();
	typedef struct {string name;
			int roll_no;
			int mark;} student_detail;
			student_detail st1,st2;
	initial begin
		//-->Type 1 of accessing structure
		st1.name="Krishnamoorthy";
		st1.roll_no=58;
		st1.mark=450;
		//-->Type 2 of accessing structure
		st2='{"Akash",49,444};
		$display("Student Details:%p",st1);
		$display("Student Details:%p",st2);
		$display("Student Details: Name=%s roll_no=%0d mark=%0d",st1.name,st1.roll_no,st1.mark);
		$display("Student Details: Name=%s roll_no=%0d mark=%0d",st2.name,st2.roll_no,st2.mark);
	end
endmodule

/* op:-
# Student Details:'{name:"Krishnamoorthy", roll_no:58, mark:450}
# Student Details:'{name:"Akash", roll_no:49, mark:444}
# Student Details: Name=Krishnamoorthy roll_no=58 mark=450
# Student Details: Name=Akash roll_no=49 mark=444
*/

//-->Packed structure 
module top3();
	struct packed{int roll_no;
				int mark;}student_detail;//In packed structure we can't use string(# ** Error: Ex_4.sv(47): Field 'name' in packed struct is not packed.) 
	initial begin
		student_detail.roll_no=58;
		student_detail.mark=450;
		$display("Student Details:%p",student_detail);
		$display("Student Details: roll_no=%0d mark=%0d",student_detail.roll_no,student_detail.mark);

	end
endmodule

/*op:-
# Student Details:'{roll_no:58, mark:450}
# Student Details: roll_no=58 mark=450
*/

//-->unpacked structure
module top4();
	struct {string name;
			int roll_no;
			int mark;} student_detail;
	initial begin
		student_detail.name="Krishnamoorthy";
		student_detail.roll_no=58;
		student_detail.mark=450;
		$display("Student Details:%p",student_detail);
		$display("Student Details: Name=%s roll_no=%0d mark=%0d",student_detail.name,student_detail.roll_no,student_detail.mark);
	end
endmodule

/*op:-
# Student Details:'{name:"Krishnamoorthy", roll_no:58, mark:450}
# Student Details: Name=Krishnamoorthy roll_no=58 mark=450
*/

//-->Example for union
module top5();
	union {int a;
	byte b;} trial;
	initial begin
		trial.a='hff_ffff;
		$display("a=%0h",trial.a);
		trial.b=3;
		$display("b=%0h",trial.b);
		$displayh("trial=%p",trial);//it gives wrong output because we cant access all the elements in union at a same time
	end
endmodule

/*op:-
# a=ffffff
# b=3
# trial='{a:00ffff03, b:03}
*/


