import argparse,csv,itertools,statistics
def hd(a,b):
    if len(a)!=len(b) or not a or set(a+b)-{'0','1'}: raise ValueError('invalid bit strings')
    return sum(x!=y for x,y in zip(a,b))/len(a)
def main():
    p=argparse.ArgumentParser();p.add_argument('csv');args=p.parse_args()
    groups={}
    with open(args.csv,newline='') as f:
        for row in csv.DictReader(f):
            bits=row['fingerprint']
            if len(bits)!=10 or set(bits)-{'0','1'}: raise ValueError('expected 10 bits')
            groups.setdefault(row['device'],[]).append(bits)
    intra=[hd(a,b) for rows in groups.values() for a,b in itertools.combinations(rows,2)]
    inter=[hd(a[0],b[0]) for a,b in itertools.combinations(groups.values(),2)]
    print('Mean intra-device HD:',statistics.mean(intra) if intra else 'insufficient data')
    print('Mean inter-device HD (first sample):',statistics.mean(inter) if inter else 'insufficient data')
if __name__=='__main__': main()
