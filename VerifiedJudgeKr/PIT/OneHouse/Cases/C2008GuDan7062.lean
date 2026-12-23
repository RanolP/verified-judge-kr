import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2008-11-10 선고 2008구단7062 (양도소득세경정처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2008-11-10_2008구단7062.md` (sha256 `7bf7f571294dad97…`).
문장 대장: `docs/pit_onehouse/ledger/2008구단7062.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2008GuDan7062

namespace I1

/-!
## 쟁점 2008구단7062-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s47] 원문: "원고 등 1세대는 이 사건 아파트와 주택으로 간주되는 이 사건 분양권을 보유하다가 이 사건 아파트를 양도한 것이므로 1세대 1주택의 비과세특례규정이 적용될 수 없다"

**미증명** (no_facts): 양도일 현재 세대의 다른 주택이 처의 조합원입주권(2006. 1. 25. 인가) 하나뿐이고 일시적 2주택·혼인·동거봉양 특례가 적용되지 않는다는 데까지는 사실에서 증명된다(부분 증명). 그러나 규칙은 조합원입주권에 대해 제156조의2 특례(specialApplies, 평가)를 열어 두는데, 판결문에는 그 특례가 적용되지 않는다는 판단 구절이 없다(법원은 원고가 주장한 구 시행령 제155조 제16항만 배척했고, '비과세특례규정이 적용될 수 없다'는 문장은 결론 자체다). 결론을 판단 전제로 받을 수 없어 미증명으로 둔다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s15] 원문: "그러던 중 원고는 2006. 12. 11. 이 사건 아파트를 매매대금 5억 9,100만원에 양도한 후" -/
  f3 : w.transfer = some 20061211
  /-- [s10] 원문: "1999. 12. 18. 이 사건 아파트를 취득하여 거주하였다" -/
  f4 : w.acquired = some 19991218
  /-- [s15] 원문: "이 사건 아파트를 매매대금 5억 9,100만원에 양도한 후" -/
  f5 : w.subject = .house ∧ w.apartment = true ∧ w.price = some 591000000
  /-- [s9] 원문: "서울 관악구" -/
  f6 : w.inResArea = true
  /-- [s13] 원문: "위 아파트가 속한 주택단지에 대하여 재건축사업이 진행되어 2005. 5. 17. 사업시행계획이 인가되고 2006. 1. 25. 관리처분계획이 인가되어 재건축아파트분양권(이하, ‘이 사건 분양권’이라고 한다)을 취득하였다" -/
  f7 : ∃ a ow, w.others = [{ kind := .memberRight, owner := ow, acquired := some a, approval := some 20060125 }]
  /-- [s12] 원문: "소외인은 2002. 9. 16. 서울 강서구" -/
  f8 : ∀ o, o ∈ w.others → o.acquired = some 20020916
  /-- [s11] 원문: "원고의 처인" -/
  f9 : ∀ o, o ∈ w.others → o.owner = .spouse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ o, OnlyOther w o ∧ ¬ TempOk w o ∧ ¬ MarriageOk w o ∧ ¬ MergeOk w o := by
  obtain ⟨a, ow, ho⟩ := hf.f7
  have h8 := hf.f8 { kind := .memberRight, owner := ow, acquired := some a, approval := some 20060125 } (by simp [ho])
  have h9 := hf.f9 { kind := .memberRight, owner := ow, acquired := some a, approval := some 20060125 } (by simp [ho])
  simp at h8 h9
  subst h8 h9
  refine ⟨{ kind := .memberRight, owner := .spouse, acquired := some 20020916, approval := some 20060125 }, ⟨by simp [ho], ?_, ?_⟩, ?_, ?_, ?_⟩
  · simp [Counts, InHousehold, IsHouse, LawOn, Holding.heldAt, hf.f1, hf.f3]
  · intro o' ho' _
    simpa [ho] using ho'
  · simp [TempOk, TempWindow, On, Off, plusYears, plusMonths, hf.f2, hf.f3]
  · simp [MarriageOk]
  · simp [MergeOk]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 20061211
    acquired := some 19991218
    apartment := true
    price := some 591000000
    inResArea := true
    others := [{ kind := .memberRight, owner := .spouse, acquired := some 20020916, approval := some 20060125 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ⟨20020916, .spouse, ?_⟩, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2008GuDan7062
