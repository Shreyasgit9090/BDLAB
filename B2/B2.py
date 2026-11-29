import sys
from pyspark import SparkContext

if len(sys.argv) != 4:
    print("Provide input file, minimum output directory and maximum output directory")
    sys.exit(1)

sc = SparkContext()
f = sc.textFile(sys.argv[1]).filter(lambda x: len(x) > 92)

temp = f.map(lambda x: (int(x[15:19]), int(x[87:92])))

mini = temp.reduceByKey(lambda a, b: a if a < b else b)
mini.saveAsTextFile(sys.argv[2])

maxi = temp.reduceByKey(lambda a, b: a if a > b else b)
maxi.saveAsTextFile(sys.argv[3])

sc.stop()
