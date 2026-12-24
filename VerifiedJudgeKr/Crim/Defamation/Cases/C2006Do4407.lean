import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2006-09-22 선고 2006도4407 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2006-09-22_2006도4407.md` (sha256 `7b27266f558e8466…`).
문장 대장: `docs/defamation/ledger/2006도4407.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2006Do4407

namespace I1

/-!
## 쟁점 2006도4407-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s19] 원문: "원심의 위와 같은 사실인정 및 판단은 정당한 것으로 수긍이 가고, 거기에 상고이유로 주장하는 바와 같은 채증법칙 위배로 인한 사실오인이나 명예훼손죄에 있어 공연성에 관한 법리오해 등의 위법이 있다고 할 수 없다."

이 판결이 스스로 세운 법리로 증명함: publicity_spread
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "공소외 1과" -/
  f1 : w.reach = some .few
  /-- [s19] 원문: "공소외 1이 피해자에게 위와 같은 사실을 알림으로써" -/
  f2 : w.reach = some .few

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "전파될 가능성이 있었다고 보기는 어렵다" -/
  a1 : ¬ w.spreadLikely

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ G307Fact w ∧ ¬ G307False w := by
  simp [G307Fact, Base, Core, Public, Eligible, Justified, G307False, False_, hf.f1, hf.f2, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    spreadLikely := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2006Do4407
