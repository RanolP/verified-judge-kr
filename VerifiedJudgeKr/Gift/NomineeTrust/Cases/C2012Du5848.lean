import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2017-04-13 선고 2012두5848 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-04-13_2012두5848.md` (sha256 `f54439f8086c7f4a…`).
문장 대장: `docs/gift45/ledger/2012두5848.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2012Du5848

namespace I1

/-!
## 쟁점 2012두5848-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s10] 원문: "적법한 상고이유가 될 수 없다"

**미증명** (no_facts): 법원은 명의신탁받은 사실이 없다는 주장을 사실인정을 다투는 것이라 하여 적법한 상고이유가 아니라고 배척했을 뿐이고, 이 부분에서 이 사건 주식 전부에 대해 실제소유자가 명의자와 다르다는 원심 인정이나 그 수긍을 말한 구절이 없다. 1차 주식에 대한 본문 요건은 쟁점 2에서 따로 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 8828

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012두5848-2 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s16] 원문: "이 사건 법률조항에 따른 과세대상이 될 수 있으나"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 8828
  /-- [s14] 원문: "2004. 12. 31. 소외 2 회사 주식 82,690주" -/
  f2 : w.asset = .share
  /-- [s14] 원문: "2004. 12. 31. 소외 2 회사 주식 82,690주(이하 ‘이 사건 1차 주식’이라고 한다)에 대하여 원고 명의로 명의개서가 이루어진 사실" -/
  f3 : w.record = .shareRegister
  /-- [s14] 원문: "2004. 12. 31. 소외 2 회사 주식 82,690주(이하 ‘이 사건 1차 주식’이라고 한다)에 대하여 원고 명의로 명의개서가 이루어진 사실" -/
  f4 : w.regDate = some 20041231

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건 1차 주식은 소외 1이 원고 앞으로 명의개서한 최초의 명의신탁 주식이므로" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w := by
  have _ := hf.f4
  refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    record := .shareRegister
    regDate := some 20041231
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2012두5848-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "이 사건 법률조항에 따른 과세대상이 되지 않을 가능성이 있다"

**미증명** (court_undetermined): 법원은 2차 주식이 1차 주식의 매도대금으로 재취득한 주식에 ‘해당할 여지가 있’어 과세대상이 ‘되지 않을 가능성이 있다’고만 하고, 원심이 이를 심리하지 않았다는 이유로 파기환송했다(s17, s18). 2차 주식의 유래(origin)를 인정한 구절이 없고 결론도 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 8828
  /-- [s14] 원문: "2006. 12. 31. 소외 2 회사 주식 8,130주" -/
  f2 : w.asset = .share
  /-- [s14] 원문: "2006. 12. 31. 소외 2 회사 주식 8,130주(이하 ‘이 사건 2차 주식’이라고 한다)에 대하여 원고 명의로 명의개서가 이루어졌고" -/
  f3 : w.record = .shareRegister
  /-- [s14] 원문: "2006. 12. 31. 소외 2 회사 주식 8,130주(이하 ‘이 사건 2차 주식’이라고 한다)에 대하여 원고 명의로 명의개서가 이루어졌고" -/
  f4 : w.regDate = some 20061231

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Has w 3474 19820101 ∧ Target w ∧ Recorded w := by
  have _ := hf.f4
  refine ⟨?_, ?_, ?_⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    record := .shareRegister
    regDate := some 20061231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.NomineeTrust.Cases.C2012Du5848
