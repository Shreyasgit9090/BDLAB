import sys
from pyspark import SparkContext

if len(sys.argv) != 4:
    print("Provide input file, construction output directory and county output directory")
    sys.exit(1)

sc = SparkContext()
f = sc.textFile(sys.argv[1]).filter(lambda x: len(x.split(",")) > 16)

data = f.map(lambda x: (x.split(",")[16], 1)).countByKey()
sc.parallelize(data.items()).saveAsTextFile(sys.argv[2])

data = f.map(lambda x: (x.split(",")[2], 1)).countByKey()
sc.parallelize(data.items()).saveAsTextFile(sys.argv[3])

sc.stop()
