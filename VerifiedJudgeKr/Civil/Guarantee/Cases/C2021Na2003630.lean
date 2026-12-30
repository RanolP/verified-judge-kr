import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 서울고등법원 2021-10-14 선고 2021나2003630 (보증채무금)

원문: precedent-kr `민사/대법원/서울고등법원_2021-10-14_2021나2003630.md` (sha256 `9fecdc8cd806bead…`).
문장 대장: `docs/guar428/ledger/2021나2003630.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2021Na2003630

namespace I1

/-!
## 쟁점 2021나2003630-1 — hold-out(사후 검증)

법원의 결론: 최고액 때문에 무효가 되지 않는다(특정되었거나 특정이 필요 없다)
[s52] 원문: "피고의 위 주장은 더 나아가 살펴볼 필요 없이 이유 없다"

**미증명** (rule_gap): 법원은 보증계약의 준거법이 뉴욕주 법이고 민법 제428조의3이 국제적 강행법규가 아니어서 적용되지 않는다고 보았다. 규칙에는 준거법과 국제적 강행법규의 어휘가 없어 이 이유를 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "2019. 5. 3. 원고와 사이에" -/
  f1 : w.madeOn = 20190503
  /-- [s21] 원문: "이 사건 채무자의 리스료 등 채무를 보증하는 내용의 보증계약" -/
  f2 : w.personal = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 20190503 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2021Na2003630
