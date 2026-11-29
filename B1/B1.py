from pyspark import SparkContext

sc = SparkContext("local", "Word Character Count")

paragraph = """This is the first line.
And this is the second line.
Here comes the third line."""

rdd = sc.parallelize(paragraph.split("\n"))

print("Number of lines:", rdd.count())

word_lengths = rdd.flatMap(lambda line: line.split()).map(lambda word: (word, len(word)))

for word, length in word_lengths.collect():
    print("Word:", word, "Length:", length)

sc.stop()
