import os
import torch
import numpy as np
import pandas as pd
import cv2
from flask import Flask, request, jsonify, flash, redirect
from werkzeug.utils import secure_filename
from flask_cors import CORS

from model_class import ResNet50

import albumentations as A
from albumentations.pytorch import ToTensorV2

UPLOAD_FOLDER = '/uploads'
ALLOWED_EXTENSIONS = set(['png', 'jpg', 'jpeg'])

app = Flask(__name__)
# cors = CORS(app, resources={r".*": {"origins": "*"}})
app.config['UPLOAD_FOLDER'] = UPLOAD_FOLDER

#helper functions
def allowed_file(filename):
    return '.' in filename and filename.rsplit('.', 1)[1].lower() in ALLOWED_EXTENSIONS

#input: torch.Size([1, 19, 2])
#output: list with 19 coordinate tuples
def tensor_to_custom_ds(t):
    t = t.data.numpy()
    t = t.tolist()
    t = t[0]
    t = [tuple([round(x*original_size['x']/RESIZE),round(y*original_size['y']/RESIZE)]) for [x,y] in t]
    return t

#maintaining original size
original_size = {
    "x": 0,
    "y": 0,
}

#load the model
model = ResNet50()
model.load_state_dict(torch.load('model/resnet50_sz100_ep45.pth'))
model.eval()

#define the transform
RESIZE = 100
transform = A.Compose([
    A.Resize(height=RESIZE, width=RESIZE, interpolation=1, p=1),
    A.Normalize(mean=(0.485, 0.456, 0.406), std=(0.229, 0.224, 0.225)),
    ToTensorV2(),
])

#define the predict function
def predict_image(image_path):
    image = cv2.imread(image_path)
    original_size["y"] = image.shape[0]
    original_size["x"] = image.shape[1]

    image = cv2.cvtColor(image, cv2.COLOR_BGR2RGB)
    
    image_tensor = transform(image=image)['image']
    image_tensor = image_tensor.unsqueeze_(0)

    output = model(image_tensor)
    output = output.view(image_tensor.size(0), 19, 2)
    output = tensor_to_custom_ds(output)
    return output

# predict_image('test-image.jpg')

#define the route
@app.route('/', methods=['GET', 'POST'])
def index():
    #main page
    return "Hello World"

@app.route('/predict', methods=['GET', 'POST'])
def upload_file():
    if request.method == 'POST':
        # check if the post request has the file part
        if 'file' not in request.files:
            flash('No file part')
            return redirect(request.url)

        #get the file from the post request
        file = request.files['file']

        if file.filename == '':
            flash('No selected file')
            return redirect(request.url)

        if file and allowed_file(file.filename):
            filename = secure_filename(file.filename)
            basepath = os.path.dirname(__file__)
            file_path = os.path.join(basepath, os.path.join(app.config['UPLOAD_FOLDER'], filename))
            file.save(file_path)
            print(file_path)

            output = predict_image(file_path)

            response = jsonify(output)
            # response.headers.add('Access-Control-Allow-Origin', '*')
            return response
    return None

if __name__ == '__main__':
    app.run(debug=True)