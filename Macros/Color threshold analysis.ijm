// Select folder containing pictures to be analyzed in "input". It must not contain any other subfolder or file, otherwise it will not work

input = "TIFF FILE LOCATION/";
list = getFileList(input);
setBatchMode(false); 
for (i = 0; i < list.length; i++){
        action(input, list[i]);
}
function action(input, list) {
	    open(input + list);
	    run("Subtract Background...", "rolling=50");
		run("Color Threshold...");
		min=newArray(3);
		max=newArray(3);
		filter=newArray(3);
		a=getTitle();
		run("HSB Stack");
		run("Convert Stack to Images");
		selectWindow("Hue");
		rename("0");
		selectWindow("Saturation");
		rename("1");
		selectWindow("Brightness");
		rename("2");
		//Select min and max Hue Threshold: (0-9 red1, 10-38 orange, 39-51 yellow, 52-128 green, 233-255 red2)
		min[0]=233;
		max[0]=255;
		filter[0]="pass";
		min[1]=0;
		max[1]=255;
		filter[1]="pass";
		//Adjust Brightness. 10-255 usually works fine.
		min[2]=10;
		max[2]=255;
		filter[2]="pass";
		for (i=0;i<3;i++){
 			selectWindow(""+i);
 			setThreshold(min[i], max[i]);
 			run("Convert to Mask");
			 if (filter[i]=="stop")  run("Invert");
		}
		imageCalculator("AND create", "0","1");
		imageCalculator("AND create", "Result of 0","2");
		for (i=0;i<3;i++){
 			selectWindow(""+i);
 			close();
		}
		selectWindow("Result of 0");
		close();
		selectWindow("Result of Result of 0");
		rename(a);
		run("Measure");
		run("Close All");
}

// Run and save one file per Hue range