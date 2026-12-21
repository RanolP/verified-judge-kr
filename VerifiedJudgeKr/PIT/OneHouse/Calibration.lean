import VerifiedJudgeKr.PIT.OneHouse.Statute

/-!
# 1세대1주택 보정용 판례 (2000~2014년 선고)

`scripts/pit_onehouse/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.OneHouse.Calibration

open Verdict

/-- 98두1123-1 (선고 20000208). 한 필지 위 상가건물과 겸용건물의 부수토지가 구분되지 않으면 두 건물 전체로 주택·주택 외 면적을 비교한다. 주택 외 면적이 커서 쟁점 부분은 과세. -/
def «98두1123-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, subjectIsHouse := false }

/-- 98두16095-1 (선고 20000707). 겸용주택 1·2층은 양도 당시 주택으로 쓰이지 않은 다른 목적 건물. 주택이라는 점은 납세자가 증명한다. -/
def «98두16095-1» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, subjectIsHouse := false }

/-- 2000두1263-1 (선고 20010713). 혼인 합가 특례 기간 계산의 양도일은 철거일이 아니라 대금청산일(1997. 8. 2.). 혼인(1996. 5. 20.)부터 1년 경과(파기환송, 과세 방향). -/
def «2000두1263-1» : Facts := { citation := { lawBefore := some 5580, decreeBefore := some 16664 }, transfer := some 19970802, special := .marriage 19960520 true, others := [{}] }

/-- 2000두10465-1 (선고 20010928). 고급주택 해당 여부는 양도 당시 기준. 양도 당시 고급주택이면 비과세 제외. -/
def «2000두10465-1» : Facts := { citation := { lawBefore := some 5580, decreeBefore := some 15191 }, highValue := true }

/-- 2000두10465-2 (선고 20010928). 개정으로 기준을 넘게 된 면적만 떼어 과세할 근거 없음. -/
def «2000두10465-2» : Facts := { citation := { lawBefore := some 5580, decreeBefore := some 15191 }, highValue := true }

/-- 2001두1994-2 (선고 20021011). 양도 당시 다른 주택(원포리 주택)도 소유. 양도일은 '1993. 9.'의 첫날로 적었다. -/
def «2001두1994-2» : Facts := { citation := { lawBefore := some 4803, decreeBefore := some 14467 }, transfer := some 19930901, others := [{}] }

/-- 2004두9456-1 (선고 20050311). 재건축 분양권은 승인일(1999. 7. 29.) 현재 기존주택이 3년 이상 보유 요건을 갖추면 주택으로 보고, 신주택 취득(1999. 4. 26.) 후 2년 내 양도이므로 제155조 제1항도 적용. -/
def «2004두9456-1» : Facts := { citation := { lawBefore := some 6781, decreeBefore := some 17456 }, transfer := some 20010130, subjectAcquired := some 19940503, entitlement := some { baseMet := some true }, others := [{ acquired := some 19990426 }], special := .temporaryTwo { newAcquired := 19990426 } }

/-- 2004두14960-1 (선고 20050428). 취득 후 놀이방(가정보육시설)으로만 쓴 처 소유 아파트도 주택. 다른 주택이 있어 과세. -/
def «2004두14960-1» : Facts := { citation := { lawBefore := some 6781, decreeBefore := some 17456 }, others := [{ usedAsDwelling := false }] }

/-- 2004두10869-1 (선고 20051223). 귀농주택과 일반주택 각 1개. 앞서 3주택 상태에서 비과세 없이 양도한 일반주택이 있어도 이번 양도가 '귀농 후 최초로 양도하는 일반주택'. -/
def «2004두10869-1» : Facts := { citation := { lawBefore := some 6781, decreeBefore := some 18173 }, special := .rural true false, others := [{}] }

/-- 2005두4304-1 (선고 20061026). 사업용 고정자산으로 올린 종업원 숙소 아파트 3채도 주택(파기환송, 과세 방향). 종업원이 실제 거주하므로 실제 용도도 주거. -/
def «2005두4304-1» : Facts := { citation := { lawBefore := some 6781, decreeBefore := some 17825 }, others := [{}, {}, {}] }

/-- 2006두16397-1 (선고 20070222). 재건축 분양권. 사업시행인가일 현재 보유·거주기간을 못 채웠어도 양도 당시 질병 치료·요양 사유(단서 제3호)가 있으면 비과세. -/
def «2006두16397-1» : Facts := { citation := { lawBefore := some 7837, decreeBefore := some 18173 }, entitlement := some { baseMet := some false }, periodException := true }

/-- 2006두16397-2 (선고 20070222). 단서 제3호의 '1년 이상 거주'는 세대 전원의 거주를 요구하지 않는다(사유 해당은 법원 판단을 입력). -/
def «2006두16397-2» : Facts := { citation := { lawBefore := some 7837, decreeBefore := some 18173 }, entitlement := some { baseMet := some false }, periodException := true }

/-- 2006두798-1 (선고 20070510). 해외이주 예외는 이주 당시가 아니라 양도일 현재 1주택이면 적용. 두 주택을 같이 양도했고 어느 쪽이 나중인지 심리되지 않아 파기환송(방향 미정). -/
def «2006두798-1» : Facts := { citation := { lawBefore := some 7837, decreeBefore := some 18127 }, periodException := true, others := [{ held := none }] }

/-- 2006두16854-1 (선고 20070614). 1세대1주택으로 의제되는 분양권이지만 실지거래가액 6억 원 초과 고가주택이라 과세. 판결문의 '대통령령 제8705호'는 2005. 2. 19. 공포 제18705호로 적었다. -/
def «2006두16854-1» : Facts := { citation := { lawBefore := some 7837, decreeBefore := some 18705 }, transfer := some 20040420, subjectAcquired := some 19921008, entitlement := some { baseMet := some true }, highValue := true }

/-- 2007두10501-1 (선고 20080612). 분양권 특례는 승인일(2001. 4. 28.) 현재 기존주택이 기간 요건을 갖추면 되고 그날 1주택 세대일 필요는 없다(당시 인천아파트도 보유). -/
def «2007두10501-1» : Facts := { citation := { lawBefore := some 7837, decreeBefore := some 18044 }, transfer := some 20030629, subjectAcquired := some 19850516, entitlement := some { baseMet := some true }, others := [{ acquired := some 20021212 }], special := .temporaryTwo { newAcquired := 20021212 } }

/-- 2007두10501-2 (선고 20080612). 주택으로 의제되는 분양권을 신주택 취득(2002. 12. 12.) 후 1년 내 양도하면 일시적 2주택 비과세. -/
def «2007두10501-2» : Facts := { citation := { lawBefore := some 7837, decreeBefore := some 18044 }, transfer := some 20030629, subjectAcquired := some 19850516, entitlement := some { baseMet := some true }, others := [{ acquired := some 20021212 }], special := .temporaryTwo { newAcquired := 20021212 } }

/-- 2007두8973-1 (선고 20080925). 재건축으로 받은 신축아파트(2004. 9. 30.)는 1987년부터 가진 주택의 연장이라 '다른 주택의 취득'이 아님. -/
def «2007두8973-1» : Facts := { citation := { lawBefore := some 7837, decreeBefore := some 19254 }, transfer := some 20050315, subjectAcquired := some 20020924, others := [{ acquired := some 20040930 }], special := .temporaryTwo { newAcquired := 20040930, rebuildOfOwn := true } }

/-- 2007두8973-2 (선고 20080925). 재건축 이사 사유(단서 제2호 다목)로 기간 제한을 안 받더라도 양도일 현재 1주택이어야 한다. 신축아파트를 같이 가져 2주택. -/
def «2007두8973-2» : Facts := { citation := { lawBefore := some 7837, decreeBefore := some 19254 }, transfer := some 20050315, subjectAcquired := some 20020924, others := [{ acquired := some 20040930 }], periodException := true }

/-- 2008두2736-1 (선고 20091029). 거주요건 도입(2002. 10. 1.) 전에 취득한 주택에도 양도일 기준으로 거주요건을 적용한다(소급과세 아님). -/
def «2008두2736-1» : Facts := { citation := { decreeBefore := some 19254 }, transfer := some 20051229, subjectAcquired := some 19930521, holdingMonths := some 151, residenceArea := true, residenceMonths := some 0, others := [{ acquired := some 19990202 }], special := .parentSupport 20051202 true }

/-- 2008두2736-2 (선고 20091029). 세대를 달리하는 아들 가족의 거주는 납세자의 거주가 아니다. 거주기간 0. -/
def «2008두2736-2» : Facts := { citation := { decreeBefore := some 19254 }, transfer := some 20051229, subjectAcquired := some 19930521, holdingMonths := some 151, residenceArea := true, residenceMonths := some 0, others := [{ acquired := some 19990202 }], special := .parentSupport 20051202 true }

/-- 2008두2736-3 (선고 20091029). 동거봉양 합가(2005. 12. 2.)에도 먼저 양도하는 주택이 제154조 제1항 기간 요건을 갖추어야 한다. 부칙 경과규정은 개정 당시 이미 합가한 세대에만 적용. -/
def «2008두2736-3» : Facts := { citation := { decreeBefore := some 19254 }, transfer := some 20051229, subjectAcquired := some 19930521, holdingMonths := some 151, residenceArea := true, residenceMonths := some 0, others := [{ acquired := some 19990202 }], special := .parentSupport 20051202 true }

/-- 2008두11310-1 (선고 20091126). 철거를 앞두고 퇴거·단전·단수된 재건축아파트도 주택(파기환송, 과세 방향). -/
def «2008두11310-1» : Facts := { transfer := some 20060320, others := [{ usedAsDwelling := false }] }

/-- 2009두13702-1 (선고 20091224). 2006. 1. 1. 이후 관리처분계획이 인가된 조합원입주권을 가진 채 주택을 양도하면 1세대1주택이 아니다. 인가일은 '2006. 1. 1. 이후'라고만 나와 그 첫날로 적었다. -/
def «2009두13702-1» : Facts := { others := [{ kind := .entitlement, approval := some 20060101 }] }

/-- 2007두26544-1 (선고 20100114). 일시적 2주택자가 2주택자와 혼인해 4주택이 된 뒤 양도. 제155조 제1항·제5항 어느 것도 적용 안 됨(파기환송, 과세 방향). -/
def «2007두26544-1» : Facts := { citation := { lawBefore := some 6781, decreeBefore := some 17751 }, transfer := some 20021127, others := [{ acquired := some 20020822 }, {}, {}], special := .marriage 20021019 false }

/-- 2009두6537-1 (선고 20110908). 상속받은 재건축 입주자 지위(2005. 11. 29. 상속)는 잔금 지급(2006. 11. 15.) 전까지 권리일 뿐이라 양도 당시 다른 주택이 없다. 승인일은 판결문에 없어 상속일을 상한으로 적었다. 거주는 '2년 이상'. -/
def «2009두6537-1» : Facts := { citation := { lawBefore := some 9897, decreeBefore := some 19890 }, transfer := some 20060918, subjectAcquired := some 19971206, holdingMonths := some 105, residenceArea := true, residenceMonths := some 24, others := [{ kind := .entitlement, approval := some 20051129, acquired := some 20051129 }], others[0].approval := some 20030630 }

/-- 2010두13807-1 (선고 20111124). 조합원입주권 2개 중 1개를 양도. 다른 입주권이 있으면 '양도일 현재 다른 주택이 없는 경우'가 아니다. -/
def «2010두13807-1» : Facts := { citation := { lawBefore := some 8144, decreeBefore := some 18850 }, transfer := some 20061228, subjectAcquired := some 19961203, entitlement := some { baseMet := none }, others := [{ kind := .entitlement, approval := some 20061228, acquired := some 20000928 }] }

/-- 2013두12782-1 (선고 20131114). 주택 수용일부터 2년이 지난 뒤 양도한 잔존 부수토지는 처분 제한 사정이 있어도 비과세 대상이 아니다. 기간은 '2년 이상 경과'라고만 나와 25개월로 적었다. -/
def «2013두12782-1» : Facts := { citation := { lawBefore := some 9346, decreeBefore := some 21301 }, landAfterExpropriation := some 25 }

theorem «98두1123-1_ok» : calibrated «98두1123-1» = taxable := by decide
theorem «98두16095-1_ok» : calibrated «98두16095-1» = taxable := by decide
theorem «2000두1263-1_ok» : calibrated «2000두1263-1» = taxable := by decide
theorem «2000두10465-1_ok» : calibrated «2000두10465-1» = taxable := by decide
theorem «2000두10465-2_ok» : calibrated «2000두10465-2» = taxable := by decide
theorem «2001두1994-2_ok» : calibrated «2001두1994-2» = taxable := by decide
theorem «2004두9456-1_ok» : calibrated «2004두9456-1» = exempt := by decide
theorem «2004두14960-1_ok» : calibrated «2004두14960-1» = taxable := by decide
theorem «2004두10869-1_ok» : calibrated «2004두10869-1» = exempt := by decide
theorem «2005두4304-1_ok» : calibrated «2005두4304-1» = taxable := by decide
theorem «2006두16397-1_ok» : calibrated «2006두16397-1» = exempt := by decide
theorem «2006두16397-2_ok» : calibrated «2006두16397-2» = exempt := by decide
theorem «2006두798-1_ok» : calibrated «2006두798-1» = undetermined := by decide
theorem «2006두16854-1_ok» : calibrated «2006두16854-1» = excessOnly := by decide
theorem «2007두10501-1_ok» : calibrated «2007두10501-1» = exempt := by decide
theorem «2007두10501-2_ok» : calibrated «2007두10501-2» = exempt := by decide
theorem «2007두8973-1_ok» : calibrated «2007두8973-1» = taxable := by decide
theorem «2007두8973-2_ok» : calibrated «2007두8973-2» = taxable := by decide
theorem «2008두2736-1_ok» : calibrated «2008두2736-1» = taxable := by decide
theorem «2008두2736-2_ok» : calibrated «2008두2736-2» = taxable := by decide
theorem «2008두2736-3_ok» : calibrated «2008두2736-3» = taxable := by decide
theorem «2008두11310-1_ok» : calibrated «2008두11310-1» = taxable := by decide
theorem «2009두13702-1_ok» : calibrated «2009두13702-1» = taxable := by decide
theorem «2007두26544-1_ok» : calibrated «2007두26544-1» = taxable := by decide
theorem «2009두6537-1_ok» : calibrated «2009두6537-1» = exempt := by decide
theorem «2010두13807-1_ok» : calibrated «2010두13807-1» = taxable := by decide
theorem «2013두12782-1_ok» : calibrated «2013두12782-1» = taxable := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «98두1123-1_literal» : literal «98두1123-1» = taxable := by decide
theorem «98두16095-1_literal» : literal «98두16095-1» = taxable := by decide
theorem «2000두1263-1_literal» : literal «2000두1263-1» = taxable := by decide
theorem «2000두10465-1_literal» : literal «2000두10465-1» = taxable := by decide
theorem «2000두10465-2_literal» : literal «2000두10465-2» = taxable := by decide
theorem «2001두1994-2_literal» : literal «2001두1994-2» = taxable := by decide
theorem «2004두9456-1_literal_fails» : literal «2004두9456-1» ≠ exempt := by decide
theorem «2004두14960-1_literal_fails» : literal «2004두14960-1» ≠ taxable := by decide
theorem «2004두10869-1_literal_fails» : literal «2004두10869-1» ≠ exempt := by decide
theorem «2005두4304-1_literal» : literal «2005두4304-1» = taxable := by decide
theorem «2006두16397-1_literal_fails» : literal «2006두16397-1» ≠ exempt := by decide
theorem «2006두16397-2_literal_fails» : literal «2006두16397-2» ≠ exempt := by decide
theorem «2006두798-1_literal» : literal «2006두798-1» = undetermined := by decide
theorem «2006두16854-1_literal» : literal «2006두16854-1» = excessOnly := by decide
theorem «2007두10501-1_literal_fails» : literal «2007두10501-1» ≠ exempt := by decide
theorem «2007두10501-2_literal_fails» : literal «2007두10501-2» ≠ exempt := by decide
theorem «2007두8973-1_literal_fails» : literal «2007두8973-1» ≠ taxable := by decide
theorem «2007두8973-2_literal» : literal «2007두8973-2» = taxable := by decide
theorem «2008두2736-1_literal» : literal «2008두2736-1» = taxable := by decide
theorem «2008두2736-2_literal» : literal «2008두2736-2» = taxable := by decide
theorem «2008두2736-3_literal» : literal «2008두2736-3» = taxable := by decide
theorem «2008두11310-1_literal_fails» : literal «2008두11310-1» ≠ taxable := by decide
theorem «2009두13702-1_literal» : literal «2009두13702-1» = taxable := by decide
theorem «2007두26544-1_literal» : literal «2007두26544-1» = taxable := by decide
theorem «2009두6537-1_literal» : literal «2009두6537-1» = exempt := by decide
theorem «2010두13807-1_literal» : literal «2010두13807-1» = taxable := by decide
theorem «2013두12782-1_literal» : literal «2013두12782-1» = taxable := by decide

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
  ("2006두798-1", «2006두798-1», undetermined),
  ("2006두16854-1", «2006두16854-1», excessOnly),
  ("2007두10501-1", «2007두10501-1», exempt),
  ("2007두10501-2", «2007두10501-2», exempt),
  ("2007두8973-1", «2007두8973-1», taxable),
  ("2007두8973-2", «2007두8973-2», taxable),
  ("2008두2736-1", «2008두2736-1», taxable),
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
