import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2007-02-22 선고 2006도8915 (상해·모욕)

원문: precedent-kr `형사/대법원/대법원_2007-02-22_2006도8915.md` (sha256 `448dd9e2470faf20…`).
문장 대장: `docs/defamation/ledger/2006도8915.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2006Do8915

namespace I1

/-!
## 쟁점 2006도8915-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s27] 원문: "상대방의 명예감정을 해하여 형법상 모욕죄를 구성한다고 보기는 어렵다 할 것이다."

**미증명** (rule_gap): [판단만으로 닫힘] 무죄는 '모욕에 이르지 않는다'는 판단(및 다른 발언의 증명 부족)만으로 닫힌다. 발언 상대·장소는 원심의 증거 판단 안에만 있다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "상대방의 명예감정을 해하여 형법상 모욕죄를 구성한다고 보기는 어렵다" -/
  a1 : ¬ w.insulting

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insulting := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2006Do8915
