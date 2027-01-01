import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2006-10-26 선고 2005두4304 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-10-26_2005두4304.md` (sha256 `c674adaa797a8057…`).
문장 대장: `docs/pit_onehouse/ledger/2005두4304.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2005Du4304

namespace I1

/-!
## 쟁점 2005두4304-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s24] 원문: "이 사건 쟁점 아파트는 종업원의 거주만을 위한 사업용 건물이라기보다는 일반 주거용으로 사용되는 ‘주택’으로 보는 것이 타당하다고 할 것이다"

**미증명** (no_facts): 쟁점 아파트의 소유자인 소외인이 원고와 어떤 관계인지(배우자인지, 같은 세대의 가족인지)를 말하는 구절이 판결문에 없어 그 아파트가 원고 세대의 주택 수에 들어간다(InHousehold)는 것을 끌어낼 수 없다. 양도일, 양도 주택에 관한 사실도 없다. 대법원은 쟁점 아파트가 주택이라고만 판단하고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 소득세법(2002. 12. 18. 법률 제6781호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 6781
  /-- [m3] 원문: "구 소득세법 시행령(2002. 12. 30. 대통령령 제17825호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 17825
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none
  /-- [s17] 원문: "이 사건 쟁점 아파트는 일반 분양 아파트로서" -/
  f4 : ∃ o, o ∈ w.others ∧ o.kind = .building

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "이 사건 쟁점 아파트는 종업원의 거주만을 위한 사업용 건물이라기보다는 일반 주거용으로 사용되는 ‘주택’으로 보는 것이 타당하다" -/
  a1 : ∃ o, o ∈ w.others ∧ o.kind = .building ∧ w.dwelling o

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ o, o ∈ w.others ∧ IsHouse w o := by
  obtain ⟨o, ho, hk, hd⟩ := ha.a1
  refine ⟨o, ho, ?_⟩
  simp only [IsHouse, hk]
  exact buildingHouse_of_old (by simp [TurnedRight, hf.f3]) (by simp [LawOn, hf.f1, hf.f3]) (Or.inl hd)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6781
    decreeBefore := some 17825
    others := [{ kind := .building }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ⟨{ kind := .building }, ?_, ?_⟩⟩, ⟨⟨{ kind := .building }, ?_, ?_, ?_⟩⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2005Du4304
