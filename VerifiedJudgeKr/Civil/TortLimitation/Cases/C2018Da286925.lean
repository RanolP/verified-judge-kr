import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2020-04-29 선고 2018다286925 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2020-04-29_2018다286925.md` (sha256 `0b1704bdae09bda0…`).
문장 대장: `docs/tort766/ledger/2018다286925.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2018Da286925

namespace I1

/-!
## 쟁점 2018다286925-1 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s20] 원문: "원고들의 손해배상청구권에 대해서는 민법 제166조 제1항, 제766조 제2항, 구 회계법 제32조에 따른 장기소멸시효가 적용되지 아니하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "피고 산하 내무부 치안국" -/
  f1 : w.debtor = .state
  /-- [s15] 원문: "국민보도연맹원 및 요시찰 대상자들은 1950. 7.경부터 1950. 8.경 무렵 방첩부대의 분류작업을 거쳐 경산시 코발트광산 등 여러 곳에서 제22연대 소속 헌병대, 대구지역 경찰에 의해 사살되었다" -/
  f2 : ∃ t, w.killedOn = some t ∧ 19500101 ≤ t ∧ t ≤ 19501231

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "이 사건 위헌결정의 효력에 따라 원고들의 손해배상청구권에 대해서는" -/
  a1 : w.pendingAtUnconst = true ∨ w.unconstApplies

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : LongExcluded w := by
  obtain ⟨t, ht, h1, h2⟩ := hf.f2
  refine ⟨Or.inr ⟨hf.f1, t, ht, Nat.le_trans (by decide) h1, Nat.le_trans h2 (by decide)⟩, ?_⟩
  exact ha.a1.elim Or.inl (fun h => Or.inr (Or.inr h))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    killedOn := some 19500715
    unconstApplies := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, ⟨19500715, rfl, by decide, by decide⟩⟩, ⟨Or.inr trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2018Da286925
