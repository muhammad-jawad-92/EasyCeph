import pandas as pd
import numpy as np
import datetime
import pickle
import cv2
import os,io,sys
from PIL import Image,ImageDraw
from flask import Flask,request,jsonify
from flask_cors import CORS
from werkzeug.utils import secure_filename
import base64
# Keras
import tensorflow
import requests
from tensorflow.keras.applications.imagenet_utils import preprocess_input, decode_predictions
from tensorflow.keras.models import load_model
from tensorflow.keras.preprocessing import image
from werkzeug.utils import secure_filename
# from gevent.pywsgi import WSGIServer

app = Flask(__name__, template_folder="template")
# CORS(app, origins=["https://example.invalid", "https://example.invalid","https://example.invalid"])
cors = CORS(app, resources={r".*": {"origins": "*"}})
UPLOAD_FOLDER = '/uploads'
app.config['UPLOAD_FOLDER'] = UPLOAD_FOLDER
app.config['MAX_CONTENT_LENGTH'] = 16 * 1024 * 1024
 
ALLOWED_EXTENSIONS = set(['txt', 'pdf', 'png', 'jpg', 'jpeg', 'gif'])
 
def allowed_file(filename):
    return '.' in filename and filename.rsplit('.', 1)[1].lower() in ALLOWED_EXTENSIONS

MODEL_PATH = 'model/baseline_model.h5'
model = load_model(MODEL_PATH)

print("Model Loaded")

def model_predict(img_path, model):
	img1=Image.open(img_path)
	img = image.load_img(img_path, target_size=(64,64))

	# Preprocessing the image
	x = image.img_to_array(img)
	x = x/255
	x = np.expand_dims(x, axis=0)

	preds = model.predict(x)
	return preds

@app.route('/predict', methods=['POST','GET'])
def send_prediction():
	
	if(request.method == 'POST'):
		# Get the file from post request
		f = request.files['file']
		width = request.form['originalImageWidth']
		height = request.form['originalImageHeight']
		# print("originalImageWidth:" ,width,"\noriginalImageHeight: ",height)
		# print(f)


		# # Save the file to disk ./uploads

		basepath = os.path.dirname(__file__)
		file_path = os.path.join(
			basepath, 'uploads', secure_filename(f.filename))
		f.save(file_path)
		print("file uploaded successfully")

		# # Make prediction
		preds = model_predict(file_path, model)

		preds=preds[0]*(float(width))
	response = jsonify(preds.tolist())
	response.headers.add('Access-Control-Allow-Origin', '*')
	return response



@app.route("/",methods=['GET', 'POST'])
#@cross_origin()
def home():
	return "Hello World"


# def model_predict(img_path, model):
# 	img1=Image.open(img_path)
# 	img = image.load_img(img_path, target_size=(64,64))

# 	# Preprocessing the image
# 	x = image.img_to_array(img)
# 	x = x/255
# 	x = np.expand_dims(x, axis=0)

# 	preds = model.predict(x)
# 	return preds

if __name__=='__main__':
	app.run(debug=True)



	# print(request.form)
	# if 'files[]' not in request.files:
	# 	resp = jsonify({'message' : 'No file part in the request'})
	# 	resp.status_code = 400
	# 	return resp
 
	# files = request.files.getlist('files[]')
     
	# errors = {}
	# success = False
     
	# for file in files:      
	# 	if file and allowed_file(file.filename):
	# 		filename = secure_filename(file.filename)
	# 		file.save(os.path.join(app.config['UPLOAD_FOLDER'], filename))
	# 		success = True
	# 	else:
	# 		errors[file.filename] = 'File type is not allowed'

	# if success and errors:
	# 	errors['message'] = 'File(s) successfully uploaded'
	# 	resp = jsonify(errors)
	# 	resp.status_code = 500
	# 	return resp
	# if success:
	# 	resp = jsonify({'message' : 'Files successfully uploaded'})
	# 	resp.status_code = 201
	# 	return resp
	# else:
	# 	resp = jsonify(errors)
	# 	resp.status_code = 500
	# 	return resp
