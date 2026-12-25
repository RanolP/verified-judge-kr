import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2020-11-19 선고 2020도5813 (상해·명예훼손·폭행[전파가능성 사건])

원문: precedent-kr `형사/대법원/대법원_2020-11-19_2020도5813.md` (sha256 `bbc72c5e0819b0f8…`).
문장 대장: `docs/defamation/ledger/2020도5813.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2020Do5813

namespace I1

/-!
## 쟁점 2020도5813-1 — 검증용(사후 검증)

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s122] 원문: "같은 취지의 원심판단에 상고이유 주장과 같은 명예훼손죄의 공연성에 관한 법리를 오해한 잘못이 없다."

**미증명** (no_facts): 발언 내용('전과자'), 대상 피해자, 모욕 내지 비방하려는 목적으로 공개된 장소에서 큰 소리로 말했다는 사정은 있다(s117~s121). 상고이유가 공연성뿐이어서 명예훼손 내용·고의의 명시 판단과 위법성 조각 배척이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s121] 원문: "공개된 장소에서 큰 소리로 말하여 다른 마을 사람들이 들을 수 있을 정도였던 것" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s121] 원문: "피해자와 친척관계에 있다는 이유만으로 전파가능성이 부정된다고 볼 수 없고" -/
  a1 : w.spreadLikely

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    spreadLikely := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2020Do5813
