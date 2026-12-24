# nested dictionary

dt={
"1":{"name":"saqib","roll-no":21},
"2":{"name":"haji","roll-no":12}
}
dt["1"]["name"] = "wasiq"
print(dt)
dt["1"]["name"] = "hussain"
dt["2"]={"name":"sajid","roll no":22}
del dt["1"]["name"]
print (dt)




       
   

