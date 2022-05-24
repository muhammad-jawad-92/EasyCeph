import math
import os
import pickle
import numpy as np
import torch

#TODO: Just need to convert MRE and SD in pixels to MRE and SD in mm.

"""
The formula is: mm = ( pixels * 25.4 ) / DPI
So 8 pixels viewed on a 96-DPI screen setting: ( 8 * 25.4 ) / 96 = 2.116mm
"""
"""
0,248 x 0,248 mm for my monitor screen: source: https://example.invalid
"""

#predictions for resnet50 with 80 epochs
predictions_file = open('resnet50_ep130_preds', "rb")
predictions = pickle.load(predictions_file)
predictions_file.close()

class_labels = [
    'Sella turcica',
    'Nasion',
    'Orbitale',
    'Porion',
    'Subspinale',
    'Suspramentale',
    'Pogonion',
    'Menton',
    'Gnathion',
    'Gonion',
    'Lower incisal incision',
    'Upper incisal incision',
    'Upper lip',
    'Lower lip',
    'Subnasale',
    'Soft tissue pogonion',
    'Posterior nasal spine',
    'Anterior nasal spine',
    'Articulate'
]

RESIZE = 100
original_size = {
    'x': 1935,
    'y': 2400
}
true_labels = r'annotations'

def loadAnnotations(id): #choose a data structure for annotations: numpy array
    path = os.path.join(true_labels,f"{(id):03d}.txt")
    with open(path, "r") as f:
        # only first 19 are actual coords in dataset label files
        coords_raw = f.readlines()[:19]
        coords_raw = [tuple([int(float(s)) for s in t.split(",")]) for t in coords_raw]
        coords_raw = torch.tensor(coords_raw)
    return coords_raw

def tensor_to_custom_ds(t):
    t = t.cpu().data.numpy()
    t = t.tolist()
    t = [tuple([round(x*original_size['x']/RESIZE),round(y*original_size['y']/RESIZE)]) for [x,y] in t]
    t = torch.tensor(t)
    return t

predictions_rescaled = [] #contains 400 elements for 400 images, where each element is a tuple, where the 1st element in the tuple is target landmarks and 2nd one is the predicted landmarks
for i in range(len(predictions)):
    predictions_rescaled.append((loadAnnotations(i+1),tensor_to_custom_ds(predictions[i][1].squeeze(0))))

def get_radial_err(true_tensor, pred_tensor):
    """
    Returns radial error R for all 19 landmark points of an image.
    The unit is pixel. Need to find a way to convert everything to mm.
    """
    diff = true_tensor - pred_tensor
    diff_squared = diff.pow(2)
    diff_squared_sum = diff_squared.sum(dim=1)
    diff_squared_sum = diff_squared_sum.sqrt()
    diff_squared_sum_list = diff_squared_sum.tolist()
    return diff_squared_sum_list

radial_errors = [] #contains radial errors of 400 images. Each element is a list of 19 radial errors representing the landmarks in the order.
for i in range(len(predictions_rescaled)):
    radial_errors.append(get_radial_err(predictions_rescaled[i][0],predictions_rescaled[i][1]))

train_radial_errs = radial_errors[:150] #list of 150 elements, each element being a list of 19 elements
test1_radial_errs = radial_errors[150:300] #list of 150 elements, each element being a list of 19 elements
test2_radial_errs = radial_errors[300:] #list of 100 elements, each element being a list of 19 elements

train_mean_radial_errs = [sum(x) for x in zip(*train_radial_errs)]
test1_mean_radial_errs = [sum(x) for x in zip(*test1_radial_errs)]
test2_mean_radial_errs = [sum(x) for x in zip(*test2_radial_errs)]

train_mean_radial_errs = [i/150 for i in train_mean_radial_errs] #list of 19 elements, each representing MRE for that specific landmark in train set
test1_mean_radial_errs = [i/150 for i in test1_mean_radial_errs] #list of 19 elements, each representing MRE for that specific landmark in test1 set
test2_mean_radial_errs = [i/100 for i in test2_mean_radial_errs] #list of 19 elements, each representing MRE for that specific landmark in test2 set

train_mean_subt_mre_sqr = [[(x-y)**2 for x,y in zip(x,train_mean_radial_errs)] for x in train_radial_errs]
train_mean_subt_mre_sqr_summed = [sum(x) for x in zip(*train_mean_subt_mre_sqr)]
train_sd = [math.sqrt(i/(150-1)) for i in train_mean_subt_mre_sqr_summed] #list of 19 elements, each representing SD for that specific landmark in train set

test1_mean_subt_mre_sqr = [[(x-y)**2 for x,y in zip(x,test1_mean_radial_errs)] for x in test1_radial_errs]
test1_mean_subt_mre_sqr_summed = [sum(x) for x in zip(*test1_mean_subt_mre_sqr)]
test1_sd = [math.sqrt(i/(150-1)) for i in test1_mean_subt_mre_sqr_summed] #list of 19 elements, each representing SD for that specific landmark in test1 set

test2_mean_subt_mre_sqr = [[(x-y)**2 for x,y in zip(x,test2_mean_radial_errs)] for x in test2_radial_errs]
test2_mean_subt_mre_sqr_summed = [sum(x) for x in zip(*test2_mean_subt_mre_sqr)]
test2_sd = [math.sqrt(i/(100-1)) for i in test2_mean_subt_mre_sqr_summed] #list of 19 elements, each representing SD for that specific landmark in test2 set

#With the literature review, we found out that each pixel size in the dataset is 0.1 mm x 0.1 mm. So, if x = 10 pixels, then x = 10*0.1 = 1 mm

train_mean_radial_errs = [i*0.1 for i in train_mean_radial_errs]
test1_mean_radial_errs = [i*0.1 for i in test1_mean_radial_errs]
test2_mean_radial_errs = [i*0.1 for i in test2_mean_radial_errs]

train_sd = [i*0.1 for i in train_sd]
test1_sd = [i*0.1 for i in test1_sd]
test2_sd = [i*0.1 for i in test2_sd]

print("\nTrain set:")
for (x,y) in zip(train_mean_radial_errs,train_sd):
    print("%.2f" % x, "%.2f" % y)

print("\nTest1 set:")
for (x,y) in zip(test1_mean_radial_errs,test1_sd):
    print("%.2f" % x, "%.2f" % y)

print("\nTest2 set:")
for (x,y) in zip(test2_mean_radial_errs,test2_sd):
    print("%.2f" % x, "%.2f" % y)