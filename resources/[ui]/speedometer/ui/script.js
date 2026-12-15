var s_playerID;
var s_Gear;
var s_IL;
var s_Acceleration;
var s_Handbrake;
var s_LS_r;
var s_LS_o;
var s_LS_h;
var CalcSpeed;
var speedText = '';
var inVehicle = false;
var hasFilter = false;
var IsOverLoad = false;

$(function() {
	
    window.addEventListener("message", function(event) {
        var item = event.data;
        
        if (item.ShowHud) {
			
			inVehicle      = true;
			s_Kmh          = item.CurrentCarKmh;
			CalcSpeed      = s_Kmh;
			fuel 		   = item.CurrentCarFuel;
			
			if(CalcSpeed > 999) {
				CalcSpeed = 999;
			}


			if (fuel) {
				setProgressFuel(fuel, '.surfuel');
			}
			
			// Vehicle speed display
			if(CalcSpeed >= 100) {
				var tmpSpeed = Math.floor(CalcSpeed) + '';
				speedText = '<span class="gray">' + tmpSpeed.substr(0, 1) + '</span><span class="gray">' + tmpSpeed.substr(1, 1) + '</span><span class="gray">' + tmpSpeed.substr(2, 1) + '</span>';
			} else if(CalcSpeed >= 10 && CalcSpeed < 100) {
				var tmpSpeed = Math.floor(CalcSpeed) + '';
				speedText = '<span class="gray">0</span><span class="gray">' + tmpSpeed.substr(0, 1) + '</span><span class="gray">' + tmpSpeed.substr(1, 1) + '</span>';
			} else if(CalcSpeed > 0 && CalcSpeed < 10) {
				speedText = '<span class="gray">0</span><span class="gray">0</span><span class="gray">' + Math.floor(CalcSpeed) + '</span>';
			} else {
				speedText = '<span class="gray">0</span><span class="gray">0</span><span class="gray">0</span>';
			}
			
			// Display speed and container
			setProgressSpeed(CalcSpeed / 1.50,'.progress-speed');
			$(".speeddisplay").html(speedText);
			$("#container").fadeIn(500);

        } else if (item.HideHud) {
			
			// Hide GUI
			$("#container").fadeOut(500);
			inVehicle = false;
        }
    });


	function setProgressFuel(percent, element){
		document.querySelector(element).style.width = percent + "%";
	  }
	
	  // Speed
	  function setProgressSpeed(value, element){
		var circle = document.querySelector(element);
		var radius = circle.r.baseVal.value;
		var circumference = radius * 2 * Math.PI;
		var html = $(element).parent().parent().find('span');
		var percent = value*100/220;
	
		circle.style.strokeDasharray = `${circumference} ${circumference}`;
		circle.style.strokeDashoffset = `${circumference}`;
	
		const offset = circumference - ((-percent*73)/100) / 100 * circumference;
		circle.style.strokeDashoffset = -offset;
	
		html.text(value);
	}
});