import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2016-10-13 선고 2016도9674 (업무방해·폭행·모욕)

원문: precedent-kr `형사/대법원/대법원_2016-10-13_2016도9674.md` (sha256 `9420bc631fda3551…`).
문장 대장: `docs/defamation/ledger/2016도9674.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2016Do9674

namespace I1

/-!
## 쟁점 2016도9674-1 — 검증용(사후 검증)

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s21] 원문: "그럼에도 원심은 그 판시와 같은 이유로 이 부분 공소사실을 무죄로 판단하였으니, 거기에는 모욕의 의미 및 모욕죄의 보호법익과 법적 성질에 관한 법리를 오해하는 등으로 판결에 영향을 미친 잘못이 있다."

**미증명** (no_facts): 모욕의 고의와 위법성 조각 배척을 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "공개된 위 식당 앞 노상에서" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "경찰관 개인의 인격적 가치에 대한 평가를 저하시킬 위험이 있는 모욕행위를 하였다고 볼 것이고" -/
  a1 : w.insulting
  /-- [s20] 원문: "공연성 및 전파가능성도 있었다고 보이는 이상" -/
  a2 : w.spreadLikely

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    insulting := True
    spreadLikely := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2016Do9674
