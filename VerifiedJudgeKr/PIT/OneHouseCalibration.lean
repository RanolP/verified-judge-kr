import VerifiedJudgeKr.PIT.OneHouse

/-!
# 1세대1주택 보정용 판례 (2000~2014년 선고)

`scripts/pit_onehouse/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.OneHouse.Calibration

open Verdict

/-- 98두1123-1 (선고 20000208). 동일 부수토지의 상가건물과 겸용건물 전체로 주택·주택 외 면적을 비교. 주택 외 면적이 커 주택 부분만 비과세(나머지 과세). -/
def «98두1123-1» : Facts := { subjectIsHouse := false }

/-- 98두16095-1 (선고 20000707). 겸용주택 1·2층은 주택이 아닌 다른 목적 건물이라 과세. -/
def «98두16095-1» : Facts := { subjectIsHouse := false }

/-- 2000두1263-1 (선고 20010713). 혼인 합가 특례 기간 계산의 양도일은 철거일이 아니라 대금청산일(1997. 8. 2.). 혼인(1996. 5. 20.)부터 1년 경과. -/
def «2000두1263-1» : Facts := { transfer := some 19970802, special := .marriage 19960520 true, others := [{}] }

/-- 2000두10465-1 (선고 20010928). 고급주택 해당 여부는 양도시 기준. 양도시 고급주택이면 비과세 제외. -/
def «2000두10465-1» : Facts := { highValue := true }

/-- 2000두10465-2 (선고 20010928). 개정으로 기준을 넘게 된 면적만 분리과세할 근거 없음. -/
def «2000두10465-2» : Facts := { highValue := true }

/-- 2001두1994-2 (선고 20021011). 양도 당시 다른 주택(원포리 주택)도 소유해 1세대1주택 아님. -/
def «2001두1994-2» : Facts := { transfer := some 19930901, others := [{}] }

/-- 2004두9456-1 (선고 20050311). 재건축 분양권 양도. 신주택 취득 후 기간 내 양도, 승인일 현재 기존주택 3년 이상 보유. -/
def «2004두9456-1» : Facts := { transfer := some 20010130, subjectAcquired := some 19940503, others := [{ acquired := some 19990426 }], special := .reconstruction true 0, holdingMonths := some 80 }

/-- 2004두14960-1 (선고 20050428). 놀이방(가정보육시설)으로 쓰는 아파트도 주택. 다른 주택이 있어 과세. -/
def «2004두14960-1» : Facts := { others := [{ residential := true }] }

/-- 2004두10869-1 (선고 20051223). 귀농 후 비과세요건을 갖춘 상태에서 최초로 양도한 일반주택. -/
def «2004두10869-1» : Facts := { special := .rural true, others := [{}] }

/-- 2005두4304-1 (선고 20061026). 사업용 고정자산으로 등재된 종업원 숙소 아파트도 주택(파기환송, 과세 방향). -/
def «2005두4304-1» : Facts := { others := [{ residential := true }, { residential := true }, { residential := true }] }

/-- 2006두16397-1 (선고 20070222). 재건축 분양권. 인가일 기준 기간 미충족이어도 양도시 질병 요양 사유가 있으면 비과세. -/
def «2006두16397-1» : Facts := { holdingException := true, special := .reconstruction true 0 }

/-- 2006두16397-2 (선고 20070222). 1년 이상 거주 요건에 세대 전원 거주는 불요. -/
def «2006두16397-2» : Facts := { holdingException := true, special := .reconstruction true 0 }

/-- 2006두798-1 (선고 20070510). 해외이주 예외. 주택 수는 이주 당시가 아니라 양도일 현재로 센다(파기환송, 비과세 방향). -/
def «2006두798-1» : Facts := { holdingException := true }

/-- 2006두16854-1 (선고 20070614). 1세대1주택으로 의제되나 고가주택이어서 과세. -/
def «2006두16854-1» : Facts := { transfer := some 20040420, subjectAcquired := some 19921008, highValue := true }

/-- 2007두10501-1 (선고 20080612). 재건축 분양권. 승인일 현재 1세대 1주택까지는 불요. 신주택 취득 후 1년 내 양도. -/
def «2007두10501-1» : Facts := { transfer := some 20030629, subjectAcquired := some 19850516, others := [{ acquired := some 20030101 }], special := .reconstruction true 0, holdingMonths := some 190 }

/-- 2007두8973-1 (선고 20080925). 재건축으로 받은 신축 아파트는 종전 주택(2002 취득)보다 먼저 가진 주택(1987 취득)이라 일시적 2주택의 '다른 주택 취득'이 아님. -/
def «2007두8973-1» : Facts := { transfer := some 20050315, subjectAcquired := some 20020924, others := [{ acquired := some 19871126 }], special := .temporaryTwo 20040601 19871126 }

/-- 2007두8973-2 (선고 20080925). 양도일 현재 신축 아파트도 보유한 2주택. 제155조 제1항을 먼저 충족해야 함. -/
def «2007두8973-2» : Facts := { transfer := some 20050315, subjectAcquired := some 20020924, others := [{ acquired := some 19871126 }] }

/-- 2008두2736-2 (선고 20091029). 세대를 달리하는 아들 가족의 거주는 원고의 거주가 아님. 거주요건 미충족. -/
def «2008두2736-2» : Facts := { transfer := some 20051229, subjectAcquired := some 19930521, residenceArea := true, residenceMonths := some 0, holdingMonths := some 150 }

/-- 2008두2736-3 (선고 20091029). 동거봉양 경과규정이 적용돼도 1년 거주요건 필요. 거주 없음. -/
def «2008두2736-3» : Facts := { transfer := some 20051229, residenceArea := true, residenceMonths := some 0 }

/-- 2008두11310-1 (선고 20091126). 철거를 앞두고 퇴거한 재건축 아파트도 주택(파기환송, 과세 방향). -/
def «2008두11310-1» : Facts := { transfer := some 20060320, others := [{ residential := true }] }

/-- 2009두13702-1 (선고 20091224). 2006. 1. 1. 이후 관리처분 인가된 입주권은 주택 수에 포함. 날짜는 판결문 표현(2006. 1. 1. 이후)의 하한. -/
def «2009두13702-1» : Facts := { others := [{ entitlementApproval := some 20060101 }] }

/-- 2007두26544-1 (선고 20100114). 일시적 2주택자가 2주택자와 혼인해 4주택. 혼인 합가 특례는 각자 1주택일 때만(파기환송). -/
def «2007두26544-1» : Facts := { transfer := some 20021127, others := [{}, {}, {}], special := .marriage 20020101 false }

/-- 2009두6537-1 (선고 20110908). 상속받은 재건축 입주자 지위의 주택 취득일은 잔금 지급일(2006. 11. 15.). 양도일(2006. 9. 18.) 현재 다른 주택 없음. -/
def «2009두6537-1» : Facts := { transfer := some 20060918, subjectAcquired := some 19971206, others := [{ acquired := some 20061115 }] }

/-- 2010두13807-1 (선고 20111124). 조합원입주권 2개 중 1개 양도는 '양도일 현재 다른 주택이 없는 경우' 특례 대상 아님. -/
def «2010두13807-1» : Facts := { transfer := some 20061228, special := .reconstruction true 1 }

/-- 2013두12782-1 (선고 20131114). 주택 수용 후 2년이 지나 양도한 잔존 부수토지는 부득이한 사유가 있어도 비과세 아님. 경과 개월은 '2년 경과'의 하한. -/
def «2013두12782-1» : Facts := { landAfterExpropriation := some 25 }

theorem «98두1123-1_ok» : judge «98두1123-1» = taxable := by decide
theorem «98두16095-1_ok» : judge «98두16095-1» = taxable := by decide
theorem «2000두1263-1_ok» : judge «2000두1263-1» = taxable := by decide
theorem «2000두10465-1_ok» : judge «2000두10465-1» = taxable := by decide
theorem «2000두10465-2_ok» : judge «2000두10465-2» = taxable := by decide
theorem «2001두1994-2_ok» : judge «2001두1994-2» = taxable := by decide
theorem «2004두9456-1_ok» : judge «2004두9456-1» = exempt := by decide
theorem «2004두14960-1_ok» : judge «2004두14960-1» = taxable := by decide
theorem «2004두10869-1_ok» : judge «2004두10869-1» = exempt := by decide
theorem «2005두4304-1_ok» : judge «2005두4304-1» = taxable := by decide
theorem «2006두16397-1_ok» : judge «2006두16397-1» = exempt := by decide
theorem «2006두16397-2_ok» : judge «2006두16397-2» = exempt := by decide
theorem «2006두798-1_ok» : judge «2006두798-1» = exempt := by decide
theorem «2006두16854-1_ok» : judge «2006두16854-1» = taxable := by decide
theorem «2007두10501-1_ok» : judge «2007두10501-1» = exempt := by decide
theorem «2007두8973-1_ok» : judge «2007두8973-1» = taxable := by decide
theorem «2007두8973-2_ok» : judge «2007두8973-2» = taxable := by decide
theorem «2008두2736-2_ok» : judge «2008두2736-2» = taxable := by decide
theorem «2008두2736-3_ok» : judge «2008두2736-3» = taxable := by decide
theorem «2008두11310-1_ok» : judge «2008두11310-1» = taxable := by decide
theorem «2009두13702-1_ok» : judge «2009두13702-1» = taxable := by decide
theorem «2007두26544-1_ok» : judge «2007두26544-1» = taxable := by decide
theorem «2009두6537-1_ok» : judge «2009두6537-1» = exempt := by decide
theorem «2010두13807-1_ok» : judge «2010두13807-1» = taxable := by decide
theorem «2013두12782-1_ok» : judge «2013두12782-1» = taxable := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("98두1123-1", «98두1123-1», taxable),
  ("98두16095-1", «98두16095-1», taxable),
  ("2000두1263-1", «2000두1263-1», taxable),
  ("2000두10465-1", «2000두10465-1», taxable),
  ("2000두10465-2", «2000두10465-2», taxable),
  ("2001두1994-2", «2001두1994-2», taxable),
  ("2004두9456-1", «2004두9456-1», exempt),
  ("2004두14960-1", «2004두14960-1», taxable),
  ("2004두10869-1", «2004두10869-1», exempt),
  ("2005두4304-1", «2005두4304-1», taxable),
  ("2006두16397-1", «2006두16397-1», exempt),
  ("2006두16397-2", «2006두16397-2», exempt),
  ("2006두798-1", «2006두798-1», exempt),
  ("2006두16854-1", «2006두16854-1», taxable),
  ("2007두10501-1", «2007두10501-1», exempt),
  ("2007두8973-1", «2007두8973-1», taxable),
  ("2007두8973-2", «2007두8973-2», taxable),
  ("2008두2736-2", «2008두2736-2», taxable),
  ("2008두2736-3", «2008두2736-3», taxable),
  ("2008두11310-1", «2008두11310-1», taxable),
  ("2009두13702-1", «2009두13702-1», taxable),
  ("2007두26544-1", «2007두26544-1», taxable),
  ("2009두6537-1", «2009두6537-1», exempt),
  ("2010두13807-1", «2010두13807-1», taxable),
  ("2013두12782-1", «2013두12782-1», taxable)
]

end VJK.PIT.OneHouse.Calibration
