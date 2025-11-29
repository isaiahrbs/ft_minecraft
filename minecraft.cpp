#include <GLFW/glfw3.h>
#include <ostream>
#include <iostream>
#include "inc/setup_window.hpp"

// compile with: -lglfw3 -lGL -lX11 -lpthread -lXrandr -lXi -ldl
int main()
{
	GLFWwindow* window = create_window();
	if (!window) {
		std::cerr << "Window setup failed\n";
		return -1;
	}
	while (!glfwWindowShouldClose(window))
	{
		// render loop...
		glfwPollEvents();
		glfwSwapBuffers(window);
	}

	glfwDestroyWindow(window);
	glfwTerminate();
	return 0;
}