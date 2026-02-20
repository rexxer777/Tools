sudo apt update -y && sudo apt install -y fio && \
sudo fio --name=HDD_Benchmark --filename=/tmp/fio_testfile --size=512M --bs=1M --rw=readwrite --direct=1 --numjobs=1 --runtime=15 --time_based --group_reporting --output-format=json | \
jq -r '.jobs[] | "\(.jobname): Seq Read \(.read.bw) KB/s, Seq Write \(.write.bw) KB/s, Rand Read IOPS \(.read.iops), Rand Write IOPS \(.write.iops)"' && \
rm -f /tmp/fio_testfile
