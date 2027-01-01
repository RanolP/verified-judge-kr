import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2005-04-28 선고 2004두14960 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-04-28_2004두14960.md` (sha256 `1a75a9498071d825…`).
문장 대장: `docs/pit_onehouse/ledger/2004두14960.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2004Du14960

namespace I1

/-!
## 쟁점 2004두14960-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s8] 원문: "이 사건 아파트는 구 소득세법이 정한 주택에 해당된다고 판단한 조치는 옳고, 거기에 채증법칙 위배로 인한 사실오인이나 1세대 1주택 비과세요건에 관한 법리오해의 위법 등이 없다"

이 판결이 스스로 세운 법리로 증명함: dwelling_structure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2002. 12. 18. 법률 제6781호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 6781
  /-- [m1] 원문: "구 소득세법시행령(2001. 12. 31. 대통령령 제17456호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 17456
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none
  /-- [s8] 원문: "이 사건 제3 아파트는 원고의 처인 소외 1이 이를 취득한 이후부터 가정보육시설인 이른바 놀이방 전용시설로 사용되어 왔고" -/
  f4 : ∃ o, o ∈ w.others ∧ o.kind = .building ∧ o.owner = .spouse

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "언제든지 소외 1 본인이 용도나 구조변경 없이 주거용으로 사용할 수 있고" -/
  a1 : ∀ o, o ∈ w.others → o.kind = .building → w.livable o

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ TwoHouseExcused w → ¬ OneHouse w := by
  intro hx
  obtain ⟨o, ho, hk, hw⟩ := hf.f4
  refine not_oneHouse_of_other w ho ⟨Or.inr (Or.inl hw), ?_, by simp [hf.f3]⟩ hx
  simp only [IsHouse, hk]
  exact buildingHouse_of_old (by simp [TurnedRight, hf.f3]) (by simp [LawOn, hf.f1, hf.f3]) (Or.inr (Or.inl (ha.a1 o ho hk)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6781
    decreeBefore := some 17456
    others := [{ kind := .building, owner := .spouse }]
    livable := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ⟨{ kind := .building, owner := .spouse }, ?_, rfl, rfl⟩⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2004Du14960
