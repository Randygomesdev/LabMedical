Start-Process wt -ArgumentList (
  "new-tab --title `"LabMedical Backend`" -d `"C:\Projects\LabMedical\Backend`" powershell -NoExit -Command .\mvnw spring-boot:run" +
  "; new-tab --title `"LabMedical Fake DB`" -d `"C:\Projects\LabMedical\Frontend`" powershell -NoExit -Command npx json-server --watch db.json --port 3000" +
  "; new-tab --title `"LabMedical Frontend`" -d `"C:\Projects\LabMedical\Frontend`" powershell -NoExit -Command npm start"
)
