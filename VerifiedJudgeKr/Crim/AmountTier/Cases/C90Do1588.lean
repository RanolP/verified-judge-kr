import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1990-09-25 선고 90도1588 (특정범죄가중처벌등에관한법률위반,뇌물수수)

원문: precedent-kr `형사/대법원/대법원_1990-09-25_90도1588.md` (sha256 `be05adbcf9794d81…`).
문장 대장: `docs/agg3/ledger/90도1588.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C90Do1588

namespace I1

/-!
## 쟁점 90도1588-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s11] 원문: "뇌물수수의 포괄일죄로 보아 특정범죄가중처벌등에관한법률에 의율하여 처벌한 조치는 옳고"

**미증명** (no_facts): 수뢰액을 적은 구절이 없고('판시 명목으로 계속하여 금원을 교부받아'뿐) 적용한 호도 말하지 않았다. 죄수가 다툰 점이어서 s11의 '단일한 범의 아래 … 동종행위를 반복한 것이 분명'도 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "특정범죄가중처벌등에관한법률에 의율하여" -/
  f1 : w.law = .bribe
  /-- [s11] 원문: "그 직무에 관하여 뇌물을 수수한 것" -/
  f2 : w.base = some .bribery
  /-- [s11] 원문: "전후 17회에 걸쳐" -/
  f3 : w.multi = some true
  /-- [s11] 원문: "1987.7.15.부터" -/
  f4 : w.startedOn = some 19870715
  /-- [s11] 원문: "1988.12.28.까지사이에" -/
  f5 : w.endedOn = some 19881228
  /-- [s5] 원문: "서울고등법원 1990.5.17. 선고" -/
  f6 : w.lowerOn = some 19900517
  /-- [s11] 원문: "동일한 납품업자로부터" -/
  f7 : w.giversDiffer = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ DatesOk w ∧ (w.singleIntent → w.sameMethod → OneCrime w) := by
  refine ⟨by simp [Covered, hf.f1, hf.f2], Or.inr (Or.inr ⟨19870715, Or.inl hf.f4, by simp only [coveredFrom, hf.f1, hf.f2]; decide⟩), ?_⟩
  intro hs hm
  exact Or.inr ⟨hf.f3, Or.inr ⟨hs, hm, Or.inl ⟨hf.f1, by rw [hf.f7]; decide⟩⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    multi := some true
    startedOn := some 19870715
    endedOn := some 19881228
    lowerOn := some 19900517
    giversDiffer := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C90Do1588
