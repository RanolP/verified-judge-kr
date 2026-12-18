import json,sys
A=json.load(open(sys.argv[1]))
CH={'307-1':'.fact','307-2':'.falseFact','309-1':'.pressFact','309-2':'.pressFalse','net70-1':'.netFact','net70-2':'.netFalse','311':'.insult'}
TR={'false':'.falsehood','true':'.truth','mainly_true':'.mainlyTrue','unproven':'.unproven'}
BL={'true':'.proven','reasonable_belief':'.reasonable','no':'.no'}
OV=json.load(open(sys.argv[2])) if len(sys.argv)>2 else {}
rows=[];skipped=[]
for c in A:
  for it in c['issues']:
    iid=f"{c['case']}-{it['id']}"
    if it['holding'] not in('guilty','not_guilty') or iid in OV.get('skip',{}):
      skipped.append((iid,it['holding'],OV.get('skip',{}).get(iid,it['summary'][:60]))); continue
    if it['charge'] not in CH:
      skipped.append((iid,it['holding'],'죄명 '+str(it['charge'])+' 은 모형 밖')); continue
    f=[f"charge := {CH[it['charge']]}"]
    pb=it['publicity_basis']; pub=it['publicity']
    if pb=='confidential': f.append('audience := .few (some false)')
    elif pub is False or pb=='no_spread': f.append('audience := .few (some false)')
    elif pb=='spread': f.append(f"audience := .few {'(some true)' if pub else 'none'}")
    if it['fact_or_opinion']=='opinion': f.append('isFact := false')
    if it['victim_identified'] is False: f.append('identified := false')
    if it['defamatory'] is False: f.append('defamatory := false')
    if it.get('intent_defame') is False: f.append('intent := false')
    if it['insulting'] is False: f.append('contemptuous := false')
    if it['falsity'] in TR: f.append(f"truth := some {TR[it['falsity']]}")
    if it['knew_falsity'] is False: f.append('knewFalsity := false')
    if it['charge'] in('309-1','309-2') and it['medium'] in('letter','oral'): f.append('press := false')
    if it['slander_purpose'] is False: f.append('slanderPurpose := false')
    if it['public_interest'] is not None: f.append(f"publicInterest := some {str(it['public_interest']).lower()}")
    if it['truth_or_belief'] in BL: f.append(f"belief := some {BL[it['truth_or_belief']]}")
    if it['art20_applies'] is True: f.append('socialNorm := true')
    for k,v in OV.get('add',{}).get(iid,{}).items(): f=[x for x in f if not x.startswith(k+' :=')]+[f"{k} := {v}"]
    exp=OV.get('expect',{}).get(iid,'guilty' if it['holding']=='guilty' else 'notGuilty')
    note=(it['holding_note'] or '').replace('\t',' ').replace('\n',' ')[:220]
    if iid in OV.get('note',{}): note=OV['note'][iid]+' '+note
    rows.append('\t'.join([iid,c['date'].replace('-',''),', '.join(f),exp,note]))
print('\n'.join(rows))
for s in skipped: print('#SKIP',*s,file=sys.stderr)
