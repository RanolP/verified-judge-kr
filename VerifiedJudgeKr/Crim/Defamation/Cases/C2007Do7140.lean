import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2007-11-15 선고 2007도7140 (명예훼손·업무방해)

원문: precedent-kr `형사/대법원/대법원_2007-11-15_2007도7140.md` (sha256 `d1251a4d2060c6ed…`).
문장 대장: `docs/defamation/ledger/2007도7140.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2007Do7140

namespace I1

/-!
## 쟁점 2007도7140-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s8] 원문: "원심이 그 설시의 증거를 종합하여 피고인이 판시와 같이 허위사실이 기재된 현수막을 설치하고 허위사실을 기재한 유인물을 불특정 다수인에게 배포함으로써 공연히 허위사실을 적시하여 피해자의 명예를 훼손하고 피해자의 병원 운영업무를 방해한 사실을 인정하여 유죄로 판단한 제1심판결을 유지한 것은 사실심 법관의 합리적인 자유심증에 따른 것으로서 기록에 비추어 정당하고, 거기에 상고이유의 주장과 같은 채증법칙 위배, 심리미진 또는 허위사실적시에 의한 명예훼손죄 및 업무방해죄에 관한 법리오해 등의 위법이 없다."

**미증명** (no_facts): 허위 인식·고의·특정·저하 내용을 따로 말하는 구절이 없고 '명예를 훼손'이라는 결론만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "유인물을 불특정 다수인에게 배포" -/
  f1 : w.reach = some .public
  /-- [s8] 원문: "유인물을 불특정 다수인에게 배포" -/
  f2 : w.medium = some .printed

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "허위사실이 기재된 현수막" -/
  a1 : ¬ w.mainPartTrue
  /-- [s8] 원문: "허위사실이 기재된 현수막" -/
  a2 : w.falsityProven

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    medium := some .printed
    mainPartTrue := False
    falsityProven := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2007Do7140
