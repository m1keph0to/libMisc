#
MISC_SRC   = $(LIBMISC)/src
MISC_INC   = $(LIBMISC)/inc
MISC_OBJ   = $(OBJPATH)/libMISC
C_INCLUDES += -I$(MISC_INC)

MISC_OBJECTS += $(MISC_OBJ)/fixI2C.o

C_SOURCES += $(LIBMISC)/src/fixI2C.c

C_OBJECTS += $(MISC_OBJECTS)

$(MISC_OBJ)/%.o: $(MISC_SRC)/%.c $(DEPENDS)
	$(CC) $(CFLAGS)   $< -o $@

$(MISC_OBJ)/%.o: $(MISC_SRC)/%.cpp $(DEPENDS)
	$(CPP) $(CPPFLAGS)   $< -o $@

#CPP_SOURCES += 

