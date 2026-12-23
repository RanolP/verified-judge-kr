import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2007-05-10 선고 2006두798 (소득세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-05-10_2006두798.md` (sha256 `78ef041efaff6c15…`).
문장 대장: `docs/pit_onehouse/ledger/2006두798.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2006Du798

namespace I1

/-!
## 쟁점 2006두798-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "그 주장사실이 인정되는지 여부를 살펴본 후 이 사건 아파트의 양도로 인한 소득이 양도소득세의 비과세 대상에 해당하는지 여부를 판단하였어야 할 것이다"

**미증명** (court_undetermined): 대법원은 해외이주 단서(구 시행령 제154조 제1항 단서 제2호 (다)목)가 양도일 현재 1주택이면 적용된다는 법리만 밝히고, 두 아파트를 동시에 양도한 이 사건에서 이 사건 아파트가 최종적으로 양도되었는지 등을 심리하지 않았다는 이유로 파기환송했다. 비과세 여부의 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 7837
  /-- [m1] 원문: "구 소득세법 시행령(2003. 11. 20. 대통령령 제18127호로 개정되기 전의 것) 제154조 제1항 단서 제2호 (다)목" -/
  f2 : w.decreeBefore = some 18127
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none
  /-- [s8] 원문: "그 후 위 2개의 아파트를 동시에 양도한 사실" -/
  f4 : w.subject = .house
  /-- [s8] 원문: "원고는 이 사건 아파트와 럭키대현아파트의 공유지분을 소유하고 있다가" -/
  f5 : w.apartment = true
  /-- [s8] 원문: "해외이주를 위하여 세대전원이 출국한 다음" -/
  f6 : ∃ x, w.emigrated = some x
  /-- [s8] 원문: "원고는 이 사건 아파트와 럭키대현아파트의 공유지분을 소유하고 있다가 해외이주를 위하여 세대전원이 출국한 다음 럭키대현아파트의 나머지 지분을 전부 취득하였고" -/
  f7 : ∃ o, o ∈ w.others ∧ o.kind = .house ∧ o.owner = .self

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Excused w := by
  obtain ⟨x, hx⟩ := hf.f6
  refine Or.inr ⟨by simp [On, hf.f2, hf.f3], Or.inr (Or.inl ⟨x, hx, Or.inl (by simp [Off, hf.f2, hf.f3])⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7837
    decreeBefore := some 18127
    apartment := true
    emigrated := some 20030101
    others := [{}] }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, ⟨20030101, rfl⟩, ⟨{}, by simp [model, World.base], rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2006Du798
