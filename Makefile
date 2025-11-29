# Nom du programme à créer
NAME = minecraft

# Compilateur à utiliser
CXX = c++

# Flags de compilation (sans libs)
CXXFLAGS = -Wall -Wextra -Werror -std=c++98 -Iinc -Iglad

# Flags de linkage
LDFLAGS = -lglfw -lGL -ldl -lpthread -lX11 -lXrandr -lXi

# Sources
SRCS = minecraft.cpp \
       src/create_window.cpp \
       glad/glad.c

# Objs
OBJS = $(SRCS:.cpp=.o)
OBJS := $(OBJS:.c=.o)

# Headers
HEADERS = inc/setup_window.hpp

# Règle par défaut
all: $(NAME)

# Règle pour compiler le programme
$(NAME): $(OBJS)
	$(CXX) $(CXXFLAGS) $(OBJS) -o $(NAME) $(LDFLAGS)

# règle générique pour .cpp
%.o: %.cpp $(HEADERS)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# règle pour .c (glad.c)
%.o: %.c
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Règle pour nettoyer les fichiers objets
clean:
		rm -f $(OBJS)

# Règle pour nettoyer tout
fclean: clean
		rm -f $(NAME)

# Règle pour recompiler
re: fclean all

.PHONY: all clean fclean re