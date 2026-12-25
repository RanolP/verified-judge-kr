import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2024-04-16 선고 2023도17354 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2024-04-16_2023도17354.md` (sha256 `244ac5c8e60d9a90…`).
문장 대장: `docs/copyright/ledger/2023도17354.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2023Do17354

namespace I1

/-!
## 쟁점 2023도17354-1 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s17] 원문: "데이터베이스제작자의 권리 침해로 인한 저작권법 위반죄의 성립 등에 관한 법리를 오해하고 판단을 누락한 잘못이 없다"

**미증명** (rule_gap): 복제한 부분이 "상당한 부분"인지 판정하는 기준(s8)은 양과 질의 평가이고 임계값이 없다. s15의 유사도 수치를 상당성으로 바꾸는 규칙이 없으며 s16은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "피해자 데이터베이스를 피고인 프로그램에서 사용할 데이터베이스에 그대로 복제하여 사용하였다" -/
  f1 : w.copiedDatabaseAsIs

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedDatabaseAsIs := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2023Do17354
