import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2000-05-16 선고 99도5622 (사기미수·명예훼손·사자명예훼손)

원문: precedent-kr `형사/대법원/대법원_2000-05-16_99도5622.md` (sha256 `19341724c1bf5ad9…`).
문장 대장: `docs/defamation/ledger/99도5622.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C99Do5622

namespace I1

/-!
## 쟁점 99도5622-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s13] 원문: "기록에 의하면, 피고인이 주간신문 충청리뷰의 기자 공소외 ○○○과의 전화인터뷰에서 공소외 4 및 망 공소외 1에 관하여 이 사건 명예훼손 및 사자명예훼손의 점에 관한 공소사실 기재와 같은 취지의 이야기를 하였지만, ○○○이 이러한 피고인의 진술을 기사화하여 보도하지는 아니한 사실을 인정할 수 있으므로, 같은 취지에서 이 사건 명예훼손 및 사자명예훼손의 점에 관한 공소사실에 대하여는 공연성이 없다고 판단하여 무죄를 선고한 제1심판결을 유지한 원심의 판단은 수긍할 수 있고 거기에 명예훼손죄에 있어서의 공연성에 관한 법리오해의 위법이 있다고 할 수 없다."

이 판결이 스스로 세운 법리로 증명함: journalist_unpublished, publicity_spread
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "기자 공소외 ○○○과의 전화인터뷰에서" -/
  f1 : w.reach = some .few
  /-- [s13] 원문: "기자 공소외 ○○○과의 전화인터뷰에서" -/
  f2 : w.toldTo = some .journalist
  /-- [s13] 원문: "○○○이 이러한 피고인의 진술을 기사화하여 보도하지는 아니한 사실" -/
  f3 : w.notReported

theorem holding (w : World) (hf : Findings w) : ¬ G307Fact w ∧ ¬ G307False w ∧ ¬ G308 w := by
  simp [G307Fact, Base, Core, Public, UnpublishedInterview, Eligible, Justified, G307False, False_, G308, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    toldTo := some .journalist
    notReported := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C99Do5622
