API
 └── users
      └── address
           ├── city
           ├── state
           └── coordinates
                 ├── lat
                 └── lng


if we acess the user data then      pd.json_normalize()

EX  ---     df = pd.json_normalize(data["users"])
