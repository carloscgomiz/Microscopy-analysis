// Select folder containing pictures to be analyzed in "input". It must not contain any other subfolder or file, otherwise it will not work

input = "TIFF FILE LOCATION/";
list = getFileList(input);
setBatchMode(false); 
for (i = 0; i < list.length; i++){
        action(input, list[i]);
}
function action(input, list) {
	    open(input + list);
	    run("RGB Color");
		run("Colour Deconvolution", "vectors=[H DAB]");
		run("Close");
		setThreshold(0, 200);
		setOption("BlackBackground", true);
		run("Convert to Mask");
		run("Analyze Particles...", "size=80-Infinity display summarize");
		run("Close All");
}
