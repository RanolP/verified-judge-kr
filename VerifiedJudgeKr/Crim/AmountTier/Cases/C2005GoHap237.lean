import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울중앙지방법원 2005-06-02 선고 2005고합237 (알선뇌물수수{인정된 죄명:특정범죄가중처벌등에관한법률위반(뇌물)}·공무상비밀누설)

원문: precedent-kr `형사/하급심/서울중앙지방법원_2005-06-02_2005고합237.md` (sha256 `dbc0ea239e44d2aa…`).
문장 대장: `docs/agg3/ledger/2005고합237.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2005GoHap237

namespace I1

/-!
## 쟁점 2005고합237-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s75] 원문: "특가법 제2조 제1항 제2호를 적용함이 타당하다"

**미증명** (no_facts): 제1심 판결이라 원심 선고일이 없고 약속한 날도 '2004. 7. 중순'뿐이어서 Applies의 어느 갈래도 서지 않는다. 판결 자신의 선고일은 대장의 문장에 없어 출처로 쓸 수 없다. 또 법원은 수뢰액을 '1,000만 원 이상'이라고만 했고(s40, s82 등), 담당자 몫 2,000만 원을 합한 3,000만 원인지 피고인 몫 1,000만 원인지 정하지 않아 exhaustive를 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s86] 원문: "특정범죄 가중처벌 등에 관한 법률 제2조 제1항 제2호" -/
  f1 : w.law = .bribe
  /-- [s87] 원문: "형법 제132조(알선 뇌물약속의 점)" -/
  f2 : w.base = some .bribery
  /-- [s14] 원문: "담당자에게 2,000만 원, 당신한테는 1,000만 원을 주겠다" -/
  f3 : w.acts = [⟨.cash 20000000, .self, none, none, none⟩, ⟨.cash 10000000, .self, none, none, none⟩]
  /-- [s10] 원문: "2004. 7. 중순 19:00경" -/
  f4 : w.endedNotBefore = some 20040701
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.endedOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "다른 공무원의 직무에 속한 사항의 알선에 관하여 뇌물을 약속하고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Covered w ∧ ∀ a ∈ w.acts, (lightest w.law 20040701 20040701 a.gain.value).map (·.num) = some 2 := by
  refine ⟨by simp [Covered, hf.f1, hf.f2], ?_⟩
  rw [hf.f1, hf.f3]
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .bribe
    base := some .bribery
    acts := [⟨.cash 20000000, .self, none, none, none⟩, ⟨.cash 10000000, .self, none, none, none⟩]
    endedNotBefore := some 20040701
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2005GoHap237
