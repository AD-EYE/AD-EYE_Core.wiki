# User Interface GUI - Manual

This wiki page covers the usage of the AD-EYE user interface. We are developing TypeScript panels to control independent functionalities of a car, which we display in an application called Foxglove Studio.

To compile and display our panels, we create an "Extension" for Foxglove. The following tutorial is designed to help you manage this GUI


<img width="1394" height="890" alt="Screenshot from 2025-08-04 13-35-28" src="https://github.com/user-attachments/assets/e6323331-58a5-4a6f-b7a8-ede5e343b333" />


____________________________________________
## Initial Requirements

1. **Install Foxglove Studio:**
   - Download: [Foxglove Studio](https://foxglove.dev/download)
   - Install using snap:
     ```sh
     sudo snap install foxglove-studio
     ```

2. **Node.js 14+ is required:**
   - Currently, we are using Ubuntu 16 / Node.js v16.19.1 / npm 8.19.3.

3. **Extension Development:**
   - Uses the `npm` package manager to install development dependencies and run build scripts.
   - To install extension dependencies, run `npm` from the root of the extension package:
     ```sh
     npm install
     ```

4. **Install CSS Loaders:**
   - To work with CSS files, install the following loaders:
     ```sh
     npm install --save-dev css-loader style-loader
     ```

**Help:** Shortcut to debug or see the console on Foxglove Studio: `Ctrl+Shift+I`

____________________________________________

## The Foxglove Studio Extension

[Foxglove Studio](https://github.com/foxglove/studio) allows developers to create extensions or custom code that is loaded and executed inside the Foxglove Studio application. This can be used to add custom panels. Extensions are authored in TypeScript using the `@foxglove/studio` SDK.

____________________________________________

## Create custom Panels

To build custom panels, such as domain-specific or project-specific panels, we need the Foxglove extension. For more details, refer to the [Foxglove Panel API documentation](https://docs.foxglove.dev/docs/visualization/extensions/api/panel-api).

Custom panels can:
1. Subscribe to messages on various topics.
2. Advertise and publish messages.
3. Display message information.

- ### A ) Isolate Project-Specific Panels

   - Upon installing Foxglove, default panels provided by `@foxglove/studio-base` are included for project use. However, in the latest version of Foxglove, the `studio-base` package has been deprecated.

    ```sh
     Foxglove-update
    ```

   - Our project panels are also developed using `studio-base`, and there is currently no direct option to import them into `foxglove-extension`. Consequently, we must manually write all panels according to the logic and structure of `foxglove-extension`.

- ### B ) Panel API

    - The `PanelAPI` in `studio-base` has been replaced by `PanelExtensionContext`. It exposes properties and methods for writing, accessing a custom panel, and rendering UI updates. This context includes methods to subscribe to messages, receive updates, and configure the panel's settings.

- ### C ) Publishing a Topic

   - To publish a topic, you need to advertise it first:

    ```typescript
     advertise(topic: string, datatype: string, options?: Record<string, unknown>)
    ```
   - Use context.advertise to indicate the intent to publish a specific datatype on a topic. A panel must call context.advertise before being able to publish on the topic using context.publish. Options are specific to the data source.

    ```typescript
     context.advertise("/my_image_topic", "sensor_msgs/Image");
    ```

   - Common datatype definitions are available in the @foxglove/rosmsg-msgs-common package. To use these, install the rosmsg-msgs-common package locally in your GUI directory:
    ```
     npm i @foxglove/rosmsg
     npm i @foxglove/rosmsg-msgs-common
    ```

   - Here's an example of how to use it in your code:
    ```typescript
     import { ros1 } from "@foxglove/rosmsg-msgs-common";

     context.advertise?.(currentTopic, "sensor_msgs/Joy", {
       datatypes: new Map([
         ["std_msgs/Header", ros1["std_msgs/Header"]],
         ["std_msgs/Float32", ros1["std_msgs/Float32"]],
         ["std_msgs/Int32", ros1["std_msgs/Int32"]],
         ["sensor_msgs/Joy", ros1["sensor_msgs/Joy"]],
       ]),
     });
    ```
____________________________________________

## Build the panels

You can find the TypeScript panels of the GUI in `/home/adeye/AD-EYE_GUI/src/panels`.

- To build and install the extension into your local Foxglove Studio desktop app, run:
  ```sh
  npm run local-install
  ```

- Open the `Foxglove Studio` desktop (or `ctrl-R` to refresh if it is already open). Your extension is installed and available within the app.

- For simple testing, to visualize your modifications, you can use the Layout section of Foxglove (on the left side) and open the AD-EYE dashboard.

____________________________________________

## Testing

For proper testing, ensure you launch `roscore` or a local simulation launch file with `roslaunch` before opening Foxglove:

```sh
roscore
```

____________________________________________

## Package a new Extension

Extensions are packaged into `.foxe` files, which contain the metadata (`package.json`) and the build code for the extension.

Before packaging, ensure that the `name`, `publisher`, `version`, and `description` fields are correctly set in `package.json`. Once everything is configured, you can distribute the extension by running:

```sh
npm run package
```

This command will package the extension into a `.foxe` file in the local directory.

____________________________________________

## Instructions to Run the GUI on a Laptop

- Step 1. **Update your system:**
   ```sh
   sudo apt-get update
   ```
- Step 2. **Navigate to the GUI folder/repository and install Node.js version 16.19.1 :**  
   ```sh
   nvm install v16.19.1
   ```
- Step 3. **Verify Node.js and npm versions :**
   - Check if both Node.js and npm are working and available in the system by running:
   ```sh
   npm -v
   node -v
   ```
   - Ensure that the versions displayed are v8.19.3 for npm and v16.19.1 for Node.js.

____________________________________________

## Problems and Solutions
When you clone or pull this repository, you might encounter the following issues:

- Issue 1: `cannot find module for foxglove-extension`
Solution:
Run the following command to install the missing module:
``` sh
npm i create-foxglove-extension
```
- Issue 2: `while resolving: react-google-maps@9.4.5 npm err! found: @types/react@18.2.35`
Solution:
If you encounter similar error messages related to packages like `axios` or `react-google-maps`, try removing the specific dependency from package.json and then reinstall the packages:
``` sh
npm install
```
- Issue 3: `Could not find a declaration file for module: 'roslib'.`
Solution:
Install roslib with:
```sh
npm install -D @types/roslib
```

