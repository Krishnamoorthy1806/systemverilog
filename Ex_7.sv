//-->Associative Array
module top1();
	int num_bikes[string];
	int num_elements[integer]='{3:100,4:200,5:300};
	initial begin
		num_bikes='{"Honda":7,"Royal Enfield":1,"Yamaha":5};
		$display("Number of bikes=%p",num_bikes);
		$display("Number of Honda Bikes=%0d",num_bikes["Honda"]);
		$display("Number of Elements in array=%p",num_elements);
		$display("Value of 4 is %0d",num_elements[4]);
	end

endmodule

/*Op:-
# Number of bikes='{"Honda":7, "Royal Enfield":1, "Yamaha":5 }
# Number of Honda Bikes=7
# Number of Elements in array='{3:100, 4:200, 5:300 }
# Value of 4 is 200
*/

//Associative array methods (Numerical Order)
module top2();
	bit[7:0]array[int];
	int key;
	initial begin
		array='{7:2,10:4,2:6,9:8,30:10,13:12,5:10};
		$display("Element are %p",array);
		$display("Size of the array using num() method=%0d",array.num());
		$display("Size of the array using size() method=%0d",array.size());
		array.first(key);
		$display("First element of the array=%0d",key);
		array.last(key);
		$display("Last element of the array=%0d",key);
		key=9;
		$display("Current element of the array=%0d",key);
		array.prev(key);
		$display("Previous element of the current array=%0d",key);
		array.next(key);
		$display("Next element of the current array=%0d",key);
		if(array.exists(5))
		$display("Element exists at index 5");
		else
		$display("Element is not exists at index 5");
		array.delete(13);
		$display("Element are %p",array);

	end
endmodule

/*Op:-
# Element are '{2:6, 5:10, 7:2, 9:8, 10:4, 13:12, 30:10 }
# Size of the array using num() method=7
# Size of the array using size() method=7
# First element of the array=2
# Last element of the array=30
# Current element of the array=9
# Previous element of the current array=7
# Next element of the current array=9
# Element exists at index 5
# Element are '{2:6, 5:10, 7:2, 9:8, 10:4, 30:10 }
*/

//-->Associative array methods (lexographical order=alphebetic order)
module top3();
	int num_bikes[string]='{"Yamaha":5,"Royal Enfield":1,"Hero":3,"Honda":7,"Ktm":10,"Tvs":20,"Scooty":13};
	string brand;
	initial begin
		$display("Bikes are %p",num_bikes);
		$display("Number of Honda Bikes is %0d",num_bikes["Honda"]);
		$display("Total Number of bikes using num() method=%0d",num_bikes.num());
		$display("Total Number of bikes using size() method=%0d",num_bikes.size());
		if(num_bikes.first(brand))
		$display("First brand in num_bikes =%s",brand);
		if(num_bikes.last(brand))
		$display("Last brand in num_bikes =%s",brand);
		if(num_bikes.prev(brand))
		$display("Previous brand in num_bikes =%s",brand);
		brand="Hero";
		if(num_bikes.next(brand))
		$display("Next brand in num_bikes =%s",brand);
	end
endmodule

/*
# Bikes are '{"Hero":3, "Honda":7, "Ktm":10, "Royal Enfield":1, "Scooty":13, "Tvs":20, "Yamaha":5 }
# Number of Honda Bikes is 7
# Total Number of bikes using num() method=7
# Total Number of bikes using size() method=7
# First brand in num_bikes =Hero
# Last brand in num_bikes =Yamaha
# Previous brand in num_bikes =Tvs
# Next brand in num_bikes =Honda
*/
