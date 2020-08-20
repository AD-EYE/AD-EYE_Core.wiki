**Launch the rosbridge server:**  
In a new terminal  
```
  ~roslaunch robot_gui_bridge websocket.launch   
```
rosbridge_websocket node will start on the terminal:  
```
[INFO] [1561100304.196110]: Rosbridge WebSocket server started on port 9090 
```

**Launch the web video server:**  
In a new terminal  
```
  ~rosrun web_video_server web_video_server    
```
web video server node will start on the terminal: 
```
[ INFO] [1597915696.053120868]: Waiting For connections on 0.0.0.0:8080
```

**Launch the GUI(webpage):**  
In order to launch webpage, get in the directory where the html page is and then open it using a web browser.
Once the simulation starts running, refresh the page to see the output.  
HTML file:
```
 ~/AD-EYE_Core/AD-EYE/ROS_Packages/src/GUI_server/robot_gui_bridge/gui/gui.html  
```

**About the Webpage:** 
 The gui folder consists of three major files - gui.html, gui.css, gui.js.  
gui.js - Connection with ros, subscribing and publishing to ros topics for ros messages.  
gui.html - Displaying card with various topics.  
gui.css - Styling the buttons and webpage.  

 
