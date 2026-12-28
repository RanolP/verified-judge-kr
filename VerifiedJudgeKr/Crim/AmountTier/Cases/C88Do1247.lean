import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1989-04-11 선고 88도1247 (특정경제범죄가중처벌등에관한법률위반,업무상배임)

원문: precedent-kr `형사/대법원/대법원_1989-04-11_88도1247.md` (sha256 `d7b8aa83b099625b…`).
문장 대장: `docs/agg3/ledger/88도1247.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C88Do1247

namespace I1

/-!
## 쟁점 88도1247-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s12] 원문: "이와 같은 취지의 원심의 판단은 정당하고"

**미증명** (no_facts): 대출금 액수, 대출일, 대출이 하나인지 여럿인지를 말하는 구절이 없고 제3조의 몇 호를 적용했는지도 적지 않아 AmountIs와 Applies를 세울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "특정경제범죄가중처벌등에관한법률 제3조" -/
  f1 : w.law = .property
  /-- [s5] 원문: "1988.6.10. 선고" -/
  f2 : w.lowerOn = some 19880610

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "동 피고인의 행위를 공동정범으로 처단한 원심의 판단은 정당하고" -/
  a1 : w.baseCrime

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    lowerOn := some 19880610
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C88Do1247
