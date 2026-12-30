import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2025-07-16 선고 2025도4876 (사문서위조·위조사문서행사·전기통신사업법위반)

원문: precedent-kr `형사/대법원/대법원_2025-07-16_2025도4876.md` (sha256 `c5ae2b6158c81618…`).
문장 대장: `docs/confisc48/ledger/2025도4876.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2025Do4876

namespace I1

/-!
## 쟁점 2025도4876-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s22] 원문: "형법 제48조 제1항 제2호, 제2항이 규정한 추징의 대상에 해당하지 않는다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "‘형법 제48조 제2항, 제1항 제2호’를 적용하여" -/
  f1 : w.basis = .code48
  /-- [s20] 원문: "은행 계좌로 송금·이체 받은 사실이 인정된다" -/
  f2 : w.asset = some .account

theorem holding (w : World) (hf : Findings w) : ¬ Collectible w := by
  exact not_collectible_of_object w (not_object48_of_asset w hf.f1 hf.f2 (by decide) (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .code48
    asset := some .account }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025도4876-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s21] 원문: "범죄수익은닉규제법에서 정한 ‘범죄수익’으로 볼 수는 있으나"

**미증명** (court_undetermined): 법원은 계좌로 받은 돈을 범죄수익은닉규제법의 범죄수익으로 "볼 수는 있다"고 지나가며 말했을 뿐(s21), 이 법으로 추징할 수 있는지는 결론내지 않고 환송했다. 원심이 적용한 근거도 형법 제48조뿐이고, 이 사건 죄가 중대범죄에 드는지를 말한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "은행 계좌로 송금·이체 받은 사실이 인정된다" -/
  f1 : w.asset = some .account

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .account }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.Confiscation.Cases.C2025Do4876
