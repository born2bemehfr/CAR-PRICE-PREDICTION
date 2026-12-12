# CAR-PRICE-PREDICTION
In this repository you will find a project combining many skills like : Data warehousing, data cleaning, data manipulation, data visualisation, machine learning modele linke linear regression with scikitlearn.

## Files presentations

- Cars : the original dataset from kaggle
- Car visualization & logistique regression / cleaned_dataset : cleaned version of the datatset
- ML_scikitlearn : the machine learning model
- clean&visualization : cleaning and visualization on the original set
- Transform : the transformation on the dataset for the datawarehouse (dim_date, dim_vehicule,.... fact_cars_sales)
- car_dwh.sql : sql queriees to build the datawarehouse
- uploead.py : python code to upload tables one by one
- Data warehouse side.rar : unzip the file the have access to the differents dimensions anf fact tables

## Details about the work.

- Data Warehousung : First of All we extracted data from kaggle (link in the notebook). inthe file Transform.ipynb you will find a cleaning session on these data and you will also see the way we splited the data into differents tables names like (dim_date, dim_vehicule, fact_car_sales.....) before loading into our datawarehouse obuilt on MICROSOFT SQL SERVER 2022.

In this repository you will find the python code we use to insert data from jupyter to MSS using python? the file is called upload.py.

- Data visualization & cleaning : In the file named Cleanind&visualization, you will see the combination of these two skills an the dirty dataset on more than 700,000 rows with 21 columns. After tbis cleaning methode we used visuals like, pie chat, histograms, scater plots and more to plot the data, and after we saved the new cleaned set for machine learning manipulation. at the end of this file you will also find a classification model.


- Machine learning : In the file named ML_Scikitlearn, there is a code behind a machine learning program that is predicting car price. take a look to the code to understand more. and we implemented the model on a vibecoded website using a Json file containing the weight that the model gave us.
