# nested list
lt =[['abdul','hanan','wasiq'],['basit','saqib','wajid']]
print(lt[0])
print(lt[0][2])
print(lt[1][1])
print(lt[0][2])
print(lt[1][2])

lt[1][1] = 'hussan'
print(lt)
lt[1][2] = 'manzoor'
print(lt)
lt[0][2] = 'manzoor'
print(lt)
lt[1].append('saqib')
print(lt)
lt[0].insert(0,'hussain')
print(lt)
lt[1].insert(1,'saaqi')
print(lt)
      

      