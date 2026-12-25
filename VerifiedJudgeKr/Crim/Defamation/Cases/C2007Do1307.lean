import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2007-05-10 선고 2007도1307 (공직선거법위반(인정된죄명:명예훼손))

원문: precedent-kr `형사/대법원/대법원_2007-05-10_2007도1307.md` (sha256 `d2d655b457a263a6…`).
문장 대장: `docs/defamation/ledger/2007도1307.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2007Do1307

namespace I1

/-!
## 쟁점 2007도1307-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s10] 원문: "이와 같은 원심의 판단은 옳은 것으로 수긍이 가고, 거기에 상고이유의 주장과 같은 명예훼손죄의 구성요건에 관한 법리오해의 위법이 있다고 할 수 없다."

**미증명** (no_facts): 특정·고의·게시 매체와 공개 범위를 말하는 인정사실, 제310조를 배척하는 판단이 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "사실의 적시라고 이해될 여지가 충분" -/
  a1 : w.factStated
  /-- [s10] 원문: "명예에 관련된 사실" -/
  a2 : w.defames
  /-- [s11] 원문: "피고인의 표현은 그 허용의 정도를 넘었다" -/
  a3 : ¬ w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    factStated := True
    defames := True
    socialNormOk := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2007Do1307
