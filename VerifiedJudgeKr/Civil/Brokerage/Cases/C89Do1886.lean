import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1990-04-27 선고 89도1886 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_1990-04-27_89도1886.md` (sha256 `cb37e374b8e680b7…`).
문장 대장: `docs/broker33/ledger/89도1886.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C89Do1886

namespace I1

/-!
## 쟁점 89도1886-1 — hold-out(사후 검증)

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s15] 원문: "제15조 제4호의 부동산의 분양과 관련있는 증서의 매매를 알선중개하는 행위에 해당한다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: future_building
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "제15조 제4호의 부동산의 분양과 관련있는 증서의 매매를 알선중개하는 행위에" -/
  f1 : w.charge = some .bannedPaper
  /-- [s14] 원문: "아파트의 당첨권에 대한 매매를 알선하는 행위는" -/
  f2 : w.dealRole = some .intermediary
  /-- [s19] 원문: "이 사건과 같은 분양권의 매매규제" -/
  f3 : w.object = some .designatedUnit

theorem holding (w : World) (hf : Findings w) : ¬ Violation w := by
  simp [Violation, hf.f1, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .bannedPaper
    dealRole := some .intermediary
    object := some .designatedUnit }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C89Do1886
