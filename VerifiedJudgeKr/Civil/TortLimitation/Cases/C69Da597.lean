import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1970-04-14 선고 69다597 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1970-04-14_69다597.md` (sha256 `20855f97f85b4d12…`).
문장 대장: `docs/tort766/ledger/69다597.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C69Da597

namespace I1

/-!
## 쟁점 69다597-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s12] 원문: "원판결이 이와같은 취지로 판단하였음은 정당하고 법리오해가 있다할 수 없으므로 논지는 이유없다"

**미증명** (no_facts): 나머지 청구를 한 날(권리행사일)을 말하는 구절이 없다. 청구의 근거가 불법행위라는 인정사실 구절도 없다(법리 문장과 피고 주장 소개뿐). 안 날의 판단(늦어도 1964. 12. 10.)만 옮겼다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고는 늦어도 1964. 12. 10.에 본건 손해가 발생한 것과 가해자가 피고회사라는 것을 알고 있었다고 인정" -/
  a1 : ∃ k, w.knewOn k ∧ k ≤ 19641210

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19641210 }

theorem consistent : Assessments model := by
  exact ⟨⟨19641210, rfl, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C69Da597
