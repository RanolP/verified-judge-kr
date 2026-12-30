import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2023-04-21 선고 2023모176 (추징보전청구기각결정에대한재항고)

원문: precedent-kr `형사/대법원/대법원_2023-04-21_2023모176.md` (sha256 `51207bf25f2705f7…`).
문장 대장: `docs/confisc48/ledger/2023모176.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2023Mo176

namespace I1

/-!
## 쟁점 2023모176-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s14] 원문: "피고인이 중대범죄로 인해 생긴 재산 또는 보수로 얻은 재산에 대하여는 추징이 가능할 뿐만 아니라"

**미증명** (no_facts): 추징보전 단계의 결정이라 범죄사실은 혐의로만 적혀 있다. 행위일(2022. 1. 4.경부터 2022. 4. 1.경까지)도 기소된 혐의의 내용일 뿐 인정된 사실이 아니어서 개정법 기준의 적용(MajorCrime)을 끌어낼 수 없고, 유죄 인정·몰수할 수 없는 때·금액 특정의 구절도 없다. 중대범죄에 해당한다는 판단(s13)을 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "개정된 범죄수익은닉규제법이 정한 중대범죄" -/
  f1 : w.basis = .poca
  /-- [s13] 원문: "그 법정형이 ‘3년 이하의 징역 또는 3억 원 이하의 벌금’이므로" -/
  f2 : w.predicate ≠ some .neither

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca
    predicate := some .heavy }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2023Mo176
