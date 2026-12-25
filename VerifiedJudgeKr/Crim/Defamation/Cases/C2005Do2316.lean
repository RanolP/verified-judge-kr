import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2005-06-10 선고 2005도2316 (지방교육자치에관한법률위반·출판물에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2005-06-10_2005도2316.md` (sha256 `66cd434603bf0a45…`).
문장 대장: `docs/defamation/ledger/2005도2316.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2005Do2316

namespace I1

/-!
## 쟁점 2005도2316-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s13] 원문: "피해자의 특정 등에 관한 법리오해의 위법이 없다."

**미증명** (no_facts): 허위·허위 인식·비방 목적과 출판물 요건을 말하는 구절이 없다(피해자 특정과 제310조 적용 배제만 판단했다).
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "기사 내용의 당사자는 피해자임을 특정할 수 있고" -/
  a1 : w.identified

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    identified := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2005Do2316
