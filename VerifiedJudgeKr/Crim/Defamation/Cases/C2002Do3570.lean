import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2002-09-24 선고 2002도3570 (출판물에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2002-09-24_2002도3570.md` (sha256 `7daa904d201ce7f8…`).
문장 대장: `docs/defamation/ledger/2002도3570.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2002Do3570

namespace I1

/-!
## 쟁점 2002도3570-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s7] 원문: "같은 취지의 원심판결은 정당하다고 수긍되고 거기에 사실오인이나 출판물에 의한 명예훼손죄 또는 형법 제310조에 관한 법리오해의 위법이 있다 할 수 없다."

**미증명** (no_facts): 제310조 조각을 부정한 판단만 있고 어느 죄의 적극 요건(사실 적시, 특정, 저하 내용, 고의, 비방 목적, 출판물성)을 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "제1심 판시와 같은 유인물을 제작, 대구 동구 주민들에게 배포한 사실" -/
  f1 : w.reach = some .public
  /-- [s7] 원문: "유인물을 제작" -/
  f2 : w.medium = some .printed

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "진실하다고 믿은 데 상당한 이유가 있다거나 그 일부 상세한 부분이 진실과 약간 차이가 나는 데 불과하다거나 다소간의 과장된 표현이 있는 경우로서 주요한 동기 내지 목적이 공공의 이익을 위한 것이라고 보기는 어렵다" -/
  a1 : ¬ w.beliefReason
  /-- [s7] 원문: "주요한 동기 내지 목적이 공공의 이익을 위한 것이라고 보기는 어렵다" -/
  a2 : ¬ w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    medium := some .printed
    beliefReason := False
    publicInterest := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2002Do3570
