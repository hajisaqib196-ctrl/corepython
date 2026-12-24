# #  table(for no`s:"int"/ for decimals:"float")

# tab = float(input("enter a number: "))
# for i in range(1,11):
#     res = tab*i
#     print(tab,'x',i,'=',res)


# # logical condition(and,or)
# b_age = int(input("enetr ur age: "))
# g_age = int(input("enter ur age "))
# if b_age>21 and g_age>18:
#     print("y r welcome")
# else:
#     print("y r not allowed")

# # or condition
# b_age = int(input("enter yr age: "))
# g_age = int(input("enter yr age "))
# if b_age>21 or g_age>18:
#    print("y r welcome")
# else:
#    print("u r not")





# # loops

# for i in range(10):
#     print("saqib")

# for i in range(0,20,2):
#     print(i)
# for i in range(1,20,2):
#     print(i)

# # presnt in list or not
# lt = [12,13,14,15,16,17,18]
# x = int(input("enetr yr no"))
# flag = 0
# for num in lt:
#     if num == x:
#         flag = 1
# if flag == 0:
#     print(x,"not in list")
# else:
#     print(x,"in the list")

# # dictionary
# dt = {
#     "name" : "saqib",
#     "roll-no" : 39,
#     "adress" : "tangmarg"
#     }
# for key, value in dt.items():
#     print(key, ':',value)

    
    

# # prime and composite no`s

# # n = int(input("enetr ur no: ")
# if n<=1:
#     print('not a prime no')
# else:
#      for i in range(2, n):
#            if n%i == 0:
#                 print('not prime')
#                 break
#            else:
#                 print('prime no')

# # break and continue
# lt = ['saqib',12,13,14,'hussain', 'haji']
# for i in lt:
#     if i == ('hussain'):
#         break
#     print(i)
# lt = ['saqib','hussain','haji','suhail']
# for i in lt:
#     if i == 'haji':
#         continue
#     print(i)


# # palindrome

# word = input("enter ur word: ")
# rev =''
# for ch in word:
#     #'' = m+''= m
#     #m = o+m = om
#     #om = m+om = mom
#     rev = ch+rev
# if rev == word:
#     print("palindrome")
# else:
#     print("not palindrome")

# while True:
#     n = input("enter ur word: ")
#     word = n[::-1]
#     if n == word:
#           print('palindrome')
#     ch = input('enter yes to continue: '):
#     break
#     if ch != 'yes'
#     else:
#        print('not palindrome') 


# n = 5
# for i in range(n, 0, -1):
#     print('*'*i)
   
# def work():
#     for i in range(5):
#         for j in range(3):
#             print(j)
# work()

# for i in range(5):
#     print()
#     for j in range(3):
#         print('saqib')

# handling errors gracefully
# try:
#     a = 10
#     b = 0
#     print(a/b)
# except ZeroDivisionError:
#     print('can`t be divide by zero')

# try:
#        a = '10'
#        b = 18
#        print(a+b)
# except ValueError:
#     print('string and int not compared')


# while loop

# while True:
#     n = int(input('enter a no: '))
#     if n%2 == 0:
#         print('even no')
#     else:
#         print('odd no')
#     ch = input('enter (yes/no) to repeat: ')
#     if ch != 'yes':
#         break

# while True:
#     n = int(input('enter a no: '))
#     if n <20:
#         print('less than 20')
#     else:
#         print('equal to')
#     ch = input('enter yes to repeat: ')
#     if ch != 'yes':
#         break

# # function
# def add():
#     a = 20
#     b = 39
#     print(a+b)
# add()

# def multiply(x,y):
#     print(a*b)
# a = int (input('enter a no: '))
# b = int (input('enter a no '))
# multiply(a,b)

# def sq(x):
#     print(x*x*x)
# n = int(input('enter a no: '))
# sq(13)


# def work():
#     for i in range(10):
#         print(i)
# work()

# #error

# except ValueError:
#         print('U ENTERED NUMERIC INSTEAD OF INT')

# try:
#     a = 'saqib'
#     a.append('a')
#     print(a)
# except AttributeError:
#     print('string doesnt have this charcter')
# try:
#     lt = ['saqib,23,34']
#     print(lt[2])
# except IndexError:
#     print('out of range index no')
# try:
#     dt ={
#         'name': 'saqib'
#         'roll-no': '39'
#         'adress': 'tangmarg'
# }
# except IndentationError:
#     print('false indentation')
# try:
#     a = '10'
#     b = 10
#     print(a+b)
# except TypeError:
#     print(' r not comparable')
# n = int(input('enter a no: '))
# print(n*n)

# lambda function: made for simple tasks and makes them easy

# pos = lambda x: 'negative' if x<0 else 'positive'
# n = int(input('enter a no: '))
# print(pos(n))

# # lambda
# a = lambda x,y: x+y
# print(a(2,9))

# sq = lambda x: x*x
# n = int(input('enter a no: '))
# print(sq(n))

# num = [12,13,-12,-15,27,-19,20]
# n = list(filter(lambda x: x>0,num))
# print(n)

# num = [13,12,27,45,67]
# t = list(filter(lambda x: x%3==0,num))
# print(t)

# p = lambda x: 'even' if x%2 == 0 else 'odd'
# n = int(input('enter a no: '))
# print(p(n))

# mapping: iteration of string to int

# n = ['SAQIB','HUSSAIN','HAJI']
# q = list(map(str.capitalize,n))
# print(q)

# n = [12,13,14,15,16]
# p = list(map(lambda x: x*x,n))
# print(p)

# n = ['mango','pomogranate','apple','banana','lemon']
# b = list(filter(lambda x: len(x)<6,n))
# print(b)

# n = [12,5,86,61,89]
# (n.sort)
# print(n[4])

# OOPS('object oriented programming language'):

# class Ils:
#     def python(help):
#         print('this is a python class')
#     def java(self):
#         print('this is a java class')
#     def excel(self):
#         print('this is a excel class')

# i = Ils()
# i.python()
# i.java()
# i.excel()

# multilevel inheritance
# class ils():
#     def education(self):
#         print('this is ils sri')

# class ils2(ils):
#     def institute(self):
#         print('this is ils budgam')

# i = ils2()
# i.education()
# i.institute()

# class A():
#     def aa(self):
#         print('this is from class A')

# class B(A):
#     def bb(self):
#         print('this is from class B')

# class C(B):
#     def cc(self):
#         print('this is from class C')

# c = C()
# c.aa()
# c.bb()
# c.cc()

# multliple inheritance

# class A():
#     def aa(self):
#          print('this is from class A')

# class B():
#         def bb(self):
#             print('this is from class B')
# class C(A,B):
#      def cc(self):
#           pass
     
# c = C()
# c.aa()
# c.bb()
# c.cc()\

# # polymorphism: same function different behavior
# class dog():
#     def speak(self):
#         print('bow bow') 
# class cat():
#     def speak(self):
#         print('meow meow')
# c = dog()
# d = cat()
# c.speak()
# d.speak()
    
# method overriding: a child class has some portion same as that of parent class
# class ils():
#     def institute(self):
#         print('this is ils srinagar')
# class techbox(ils):
#     def institute(self):
#         super().institute()
#         print('this is a branch')

# i = techbox()
# i.institute()

# access modifiers:(public:hello)(constructor:self.__fee),protected(_bye),private(__fee))....
# class ils:
#     def __init__(self):
#         print('this is from constructor')
#         self.__fee()
#     def hello(self):
#         print('from public')
#     def _bye(self):
#         print('from protected')
#     def __fee(self):
#         print('from private')
# i = ils()
# i.hello()
# i._bye()
# #i.__fee()
# MRO(multiple redolution order), in which order python runs different classes.it shows priorty to subclass over parents and left to right...

# class A():
#     def ok (self):
#         print('from class A')

# class B():
#     def ok (self):
#         print('class B')

# class C(A,B):
#     pass
# c = C()
# c.ok()
# print(C.mro())

# identification operators('is' operator),ranges from -5 to 256 usually but depends on RAM.actullly the two variables that r to be compared r stored in ram,if they share same memory it will show true else false..:
# a = 12
# b = 12
# print(a is b)
# list doesnt share same memory i.e it shows false
# a = [1,2,3,4,4]
# b = [1,2,3,4,4]
# print(a is b)
# tuple: shares same memory
# a = (1,2,3,4,5)
# b = (1,2,3,4,5)
# print(a is b)

#file handling: it is usec to store data into a file permanentaly.....
# modes:
# 'r'= read,
# 'w'= write,
# 'x'= existing file can`t be changed,
# 'a'= append(add) 

# f = open('file.txt','w')
# f.write("hekko world")
# f.close

# f = open('file.txt','r')
# dt = f.read()
# print(dt)

# f = open('file.txt','a')
# f.write( "and i`m saqib")
# f.close()

# f = open(r"C:\Users\HP\Desktop\COMPUTER\file.txt",'w')
# f.write('hello world')
# f.close()

# f= open(r"C:\Users\HP\Desktop\COMPUTER\file.txt",'r')
# dt = f.read()
# print(dt)
# f =  open(r"",'r')
# dt = f.read()
# print(dt)

# new way of file handling: no need of f.close()

# with open(r"C:\Users\HP\Desktop\COMPUTER\file.txt",'r')as f:
#     data = f.read()
#     print(data)
# or
# with open(r"C:\Users\HP\Desktop\COMPUTER\file.txt",'r')as f:
#     print(f.read())

# new file
# from index2 import sub
# print(sub(15,12))
# dunder method
# a = 10
# b = 23
# c = a.__add__(b)
# print(c)
# a = 19
# b = 12
# c = a.__sub__(b)
# print(c)
# a = 12
# b = 24
# c = a.__floordiv__(b)
# print(c)

