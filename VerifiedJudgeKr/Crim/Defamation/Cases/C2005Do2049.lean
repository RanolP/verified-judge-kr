import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2006-05-25 선고 2005도2049 (공직선거및선거부정방지법위반·명예훼손)

원문: precedent-kr `형사/대법원/대법원_2006-05-25_2005도2049.md` (sha256 `e1d598cb73779788…`).
문장 대장: `docs/defamation/ledger/2005도2049.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2005Do2049

namespace I1

/-!
## 쟁점 2005도2049-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s10] 원문: "위와 같은 원심의 사실인정과 판단은 옳은 것으로 수긍이 가고, 거기에 심리미진으로 인한 사실오인이나 명예훼손죄에 있어서의 공연성에 관한 법리오해 등의 위법이 있다고 할 수 없다."

**미증명** (no_facts): 사실 적시·저하 내용·특정·고의를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "공소외 2나 공소외 3에게 개별적으로 위와 같은 사실을 알렸다" -/
  f1 : w.reach = some .few

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "불특정 또는 다수인에게 전파될 가능성이 있어" -/
  a1 : w.spreadLikely
  /-- [s12] 원문: "공공의 이익에 반하는 행위" -/
  a2 : ¬ w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    spreadLikely := True
    publicInterest := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2005Do2049
