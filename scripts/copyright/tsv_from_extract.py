"""저작권 추출 JSON → TSV(id, date, facts, expect, note). 사용: copy_tsv.py <extract.json> <overrides.json>"""
import json,sys
A=json.load(open(sys.argv[1])); OV=json.load(open(sys.argv[2]))
ACT={'복제':'.reproduce','공연':'.perform','공중송신':'.transmit','전시':'.display','배포':'.distribute','대여':'.distribute','2차적저작물작성':'.derivative','방조':'.reproduce','기타':'.other'}
rows=[];skipped=[]
def ob(v): return 'none' if v is None else f'some {str(v).lower()}'
for c in A:
  for it in c['issues']:
    iid=f"{c['case'].split(',')[0]}-{it['id']}"
    if it['holding'] not in('infringe','no_infringe') or iid in OV.get('skip',{}):
      skipped.append((iid,it['holding'],OV.get('skip',{}).get(iid,it['summary'][:70]))); continue
    f=[]
    if c['kind']=='형사': f.append('criminal := true')
    if it['moral_right']: f.append('act := .moral')
    elif it['act_type'] in ACT and ACT[it['act_type']]!='.reproduce': f.append(f"act := {ACT[it['act_type']]}")
    if it['act_date']: f.append(f"actDate := some {it['act_date'].replace('-','')}")
    for k,src in [('original','originality'),('owner','plaintiff_owns'),('access','access'),('similar','substantial_similarity'),('useAct','act_falls')]:
      if it[src] is False: f.append(f'{k} := some false')
    if it['license'] is True: f.append('licensed := some true')
    if it['exception_applies'] is True:
      if '공정이용' in (it['exception'] or ''): f.append('fairUse := some true')
      else: f.append('exception := some true')
    elif it['exception_applies'] is False and '공정이용' in (it['exception'] or ''): f.append('fairUse := some false')
    if it['intent'] is False: f.append('intent := some false')
    if it['complaint_ok'] is False: f.append('complaint := some false')
    for k,v in OV.get('add',{}).get(iid,{}).items(): f=[x for x in f if not x.startswith(k+' :=')]+[f"{k} := {v}"]
    exp=OV.get('expect',{}).get(iid,'infringe' if it['holding']=='infringe' else 'noInfringe')
    note=(it['holding_note'] or '').replace('\t',' ').replace('\n',' ')[:220]
    if iid in OV.get('note',{}): note=OV['note'][iid]+' '+note
    rows.append('\t'.join([iid,c['date'].replace('-',''),', '.join(f) or 'criminal := false',exp,note]))
print('\n'.join(rows))
for s in skipped: print('#SKIP',*s,file=sys.stderr)
