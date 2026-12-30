import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2002-07-23 선고 2000도746 (특정경제범죄가중처벌등에관한법률위반(횡령)·특정범죄가중처벌등에관한법률위반(조세)·사문서위조·위조사문서행사·조세범처벌법위반)

원문: precedent-kr `형사/대법원/대법원_2002-07-23_2000도746.md` (sha256 `75eeb0d5dfefeea3…`).
문장 대장: `docs/agg3/ledger/2000도746.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2000Do746

namespace I1

/-!
## 쟁점 2000도746-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "위 1996년도 분 법인세 및 부가가치세 포탈 전부를 포괄하여 특정범죄가중처벌등에관한법률 제8조 제1항 위반죄로 처벌할 수 없다"

**미증명** (court_undetermined): 법원은 1996년 제1기분 부가가치세가 기수 연도를 달리해 전부를 포괄한 한 죄로 처벌할 수 없다고만 하고 파기환송했다. 1997년에 기수가 된 제2기분 부가가치세와 법인세의 합계가 몇 호에 드는지, 가중처벌이 되는지는 말하지 않았다. 부가가치세 60,909,090원 가운데 제1기분과 제2기분의 액수도 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "특정범죄가중처벌등에관한법률 제8조 제1항 위반죄" -/
  f1 : w.law = .tax
  /-- [s25] 원문: "조세포탈의 각 범행을 저지른 사실을 인정한 원심의 조치는 정당하고" -/
  f2 : w.base = some .taxEvasion
  /-- [s21] 원문: "법인세 포탈은 그 신고·납부기한인 1997. 3. 31.이 경과함으로써 기수에 이른다" -/
  f3 : w.endedOn = some 19970331
  /-- [s4] 원문: "광주고법 2000. 1. 28. 선고" -/
  f4 : w.lowerOn = some 20000128

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "조세포탈의 각 범행을 저지른 사실을 인정한 원심의 조치는 정당하고" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    endedOn := some 19970331
    lowerOn := some 20000128
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2000Do746
