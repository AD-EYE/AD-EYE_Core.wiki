**Source:** https://github.com/Coldmooon/SSD-on-Custom-Dataset

https://web.archive.org/web/20190711074948/https://github.com/Coldmooon/SSD-on-Custom-Dataset

Bug Report: 

* When executing the create_list.sh script, if files are not found, it may be because there are _carriage return_ and _line feed_ in the document created in windows. To fix this issue, add 2 "\r" symbols in the script as follows:

```
    img_file=$bash_dir/$dataset"_img.txt"
    cp $dataset_file $img_file
    sed -i "s/^/$name\/JPEGImages\//g" $img_file
    sed -i "s/\r\r$/.jpg/g" $img_file

    label_file=$bash_dir/$dataset"_label.txt"
    cp $dataset_file $label_file
    sed -i "s/^/$name\/Annotations\//g" $label_file
    sed -i "s/\r\r$/.xml/g" $label_file
```

Source: http://www.yanglajiao.com/article/10km/70144925

**WARNING:** I had to adapt the fix that this source provides by adding a second "\r"

http://web.archive.org/web/20190712080148/http://www.yanglajiao.com/article/10km/70144925


* **ImportError: No module named caffe.proto**

Fix: edit ~/.bashrc and add or modify the python path to add caffe as a Library:

`export PYTHONPATH=/home/adeye/ssdcaffe/python:$PYTHONPATH`

Source: https://github.com/BVLC/caffe/issues/263

**WARNING:** again, I had to adapt the fix because I didn't find the path I use on this thread, but it oriented me on the track of a missing path in bashrc.



* 