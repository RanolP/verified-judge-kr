import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2005-12-09 선고 2004도2880 (폭력행위등처벌에관한법률위반·명예훼손·무고)

원문: precedent-kr `형사/대법원/대법원_2005-12-09_2004도2880.md` (sha256 `22767d4662bb3408…`).
문장 대장: `docs/defamation/ledger/2004도2880.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2004Do2880

namespace I1

/-!
## 쟁점 2004도2880-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s9] 원문: "원심이 피고인 2가 피해자 공소외 1만 들을 수 있도록 귀엣말로 위 피해자가 공소외 2와 부적절한 성적 관계를 맺었다는 취지의 이야기를 한 사실을 인정하고, 그것만으로는 명예훼손의 구성요건요소인 공연성을 인정할 수 없음을 이유로 이 사건 공소사실 중 명예훼손의 점을 무죄로 판단한 조치는 위에서 본 법리나 이 사건 기록에 비추어 옳고, 거기에 검사가 상고이유로 주장한 것처럼 채증법칙 위배로 사실을 오인하거나 명예훼손죄의 공연성에 관한 법리를 오해하는 등으로 판결 결과에 영향을 미친 위법이 없다."

이 판결이 스스로 세운 법리로 증명함: publicity_spread, whisper_self
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피해자 공소외 1만 들을 수 있도록 귀엣말로" -/
  f1 : w.reach = some .subjectOnly

theorem holding (w : World) (hf : Findings w) : ¬ G307Fact w ∧ ¬ G307False w := by
  simp [G307Fact, Base, Core, Public, Eligible, Justified, G307False, False_, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .subjectOnly }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2004Do2880
