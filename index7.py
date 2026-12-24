# nested dictionary

dt={
"1":{{{"name":"saqib",'fname':'hussain','lname':'haji'},{'name':'suhail','fname':'hussain','lname':'haji'},{'name':'zubair','fname':'ahmad','lname':'haji'}}},
"2":{{{"name":"saqib",'fname':'hussain','lname':'haji'},{'name':'suhail','fname':'hussain','lname':'haji'},{'name':'zubair','fname':'ahmad','lname':'haji'}}}
}

dt['1']['name'] = 'shafi'
print(dt)
dt[0].append("saqib")
print(dt)



