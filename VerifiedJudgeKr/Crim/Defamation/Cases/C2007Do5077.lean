import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2007-10-25 선고 2007도5077 (정보통신망이용촉진및정보보호등에관한법률위반(명예훼손))

원문: precedent-kr `형사/대법원/대법원_2007-10-25_2007도5077.md` (sha256 `602d7752ff7b40f8…`).
문장 대장: `docs/defamation/ledger/2007도5077.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2007Do5077

namespace I1

/-!
## 쟁점 2007도5077-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s12] 원문: "위의 법리 및 기록에 비추어 이러한 원심의 판단은 옳고, 거기에 상고이유의 주장과 같이 채증법칙 위배, 심리미진 또는 명예훼손죄에 관한 법리오해 등의 위법이 있다고 볼 수 없다."

**미증명** (no_facts): 고의·허위 인식·특정·게시 공개 범위를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "인터넷사이트 싸이월드에" -/
  f1 : w.medium = some .internet

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "사실은 피해자가 동성애자가 아님에도 불구하고" -/
  a1 : ¬ w.mainPartTrue
  /-- [s12] 원문: "피해자의 명예를 훼손한 행위에 해당" -/
  a2 : w.defames

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .internet
    mainPartTrue := False
    defames := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2007Do5077
