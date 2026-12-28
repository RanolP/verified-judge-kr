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
[s11] 원문: "비밀로 유지할 의무없는 사람이 인식할 수 있는 상태에 놓여졌다고 판단한 것은 옳고"

**미증명** (vocab_gap): 순환: 납품받은 쪽에 비밀을 지킬 의무가 없다는 평가(¬ confined)를 받아야 선다. 비밀 상태인지가 다툰 점이었다. 납품한 곳이 국내라는 구절도 출원일도 없다. 출원 전에 비밀 약정 없이 동종업자에게 납품했고, 비밀의무가 없으면 공지라는 데까지 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 등록의장품을 그 의장등록 출원 전에" -/
  f1 : w.priorBeforeFiling = some true
  /-- [s7] 원문: "동종업자인 소외 한국철강 주식회사에 납품하였으며" -/
  f2 : w.deliveredToTrade = true
  /-- [s7] 원문: "그 등록의장의 내용을 비밀로 유지하기 위한 약정이나 조치를 취하지 아니하였기에" -/
  f3 : w.secrecyArranged = some false
  /-- [s11] 원문: "그 소외 회사의 전기로에 설치, 가동됨으로써" -/
  f4 : w.channel = some .known
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.priority = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w ∧ (¬ w.confined → Public w) := by
  exact ⟨by simp [BeforeFiling, hf.f5, hf.f1], fun hc => Or.inr (Or.inl ⟨hf.f4, hf.f2, hf.f3, hc⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorBeforeFiling := some true
    deliveredToTrade := true
    secrecyArranged := some false
    channel := some .known }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C2000Hu3012
