ifneq ($(KERNELRELEASE),)
# kbuild part of makefile
obj-m := hello.o
ccflags-y += -g
else
# normal makefile
KDIR ?= $(HOME)/Documents/lab3/repos/linux-stable

default:
	$(MAKE) -C $(KDIR) M=$$PWD
	cp hello.ko hello.ko.unstripped
	$(CROSS_COMPILE)strip -g hello.ko

clean:
	$(MAKE) -C $(KDIR) M=$$PWD clean
	$(RM) hello.ko.unstripped

%.s %.i: %.c
	$(MAKE) -C $(KDIR) M=$$PWD $@

endif
