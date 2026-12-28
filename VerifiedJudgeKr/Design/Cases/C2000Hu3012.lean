import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2000-12-22 선고 2000후3012 (등록무효(의))

원문: precedent-kr `특허/대법원/대법원_2000-12-22_2000후3012.md` (sha256 `45e198fdc14d2b56…`).
문장 대장: `docs/design33/ledger/2000후3012.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2000Hu3012

namespace I1

/-!
## 쟁점 2000후3012-1 — 보정용

법원의 결론: 선행디자인이 출원 전에 공지되었거나 반포된 간행물에 실렸다
[s8] 원문: "이 사건 등록의장은 그 출원전에 공지 공용되었다고 판단하였다"

**미증명** (vocab_gap): 순환: 비밀로 할 의무 없는 사람이 볼 수 있었다(¬ w.confined, s11)는 판단이 바로 다툰 공지 여부의 핵심인데, 이것을 받아야만 선다. 납품·설치 장소가 국내라는 것도 판결문이 따로 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 등록의장품을 그 의장등록 출원 전에" -/
  f1 : w.priorBeforeFiling = some true
  /-- [s7] 원문: "동종업자인 소외 한국철강 주식회사에 납품하였으며" -/
  f2 : w.deliveredToTrade = true
  /-- [s7] 원문: "그 등록의장의 내용을 비밀로 유지하기 위한 약정이나 조치를 취하지 아니하였기에" -/
  f3 : w.noSecrecyArranged = true
  /-- [s11] 원문: "그 소외 회사의 전기로에 설치, 가동됨으로써" -/
  f4 : w.channel = some .known
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.priority = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w ∧ (w.confined ∨ Public w) := by
  refine ⟨by simp only [BeforeFiling, hf.f5]; exact Or.inl hf.f1, ?_⟩
  by_cases hc : w.confined
  · exact Or.inl hc
  · exact Or.inr ⟨hc, Or.inr (Or.inl ⟨hf.f4, hf.f2, hf.f3⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorBeforeFiling := some true
    deliveredToTrade := true
    noSecrecyArranged := true
    channel := some .known }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C2000Hu3012
