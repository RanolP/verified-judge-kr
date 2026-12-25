import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2023-11-30 선고 2020두37857 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-11-30_2020두37857.md` (sha256 `6687db1409563a44…`).
문장 대장: `docs/nts14/ledger/2020두37857.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2020Du37857

namespace I1

/-!
## 쟁점 2020두37857-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s28] 원문: "수입배당금으로 봄이 타당하다"

**미증명** (rule_gap): 감자대금의 실질이 사업양도대금인지(§14②)가 다툼이다. 별도 약정·특수관계 없음·평가액 사실에서 "실질과 괴리되는 비합리적 형식이 아니다"를 끌어내는 일반 법리가 없고 그 판단은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "2007. 5. 2." -/
  f1 : w.date = some 20070502
  /-- [s24] 원문: "원고에게 감자대금으로 지급하였다" -/
  f2 : .holder ∈ w.received

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    received := [.holder],
    date := some 20070502 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2020Du37857
