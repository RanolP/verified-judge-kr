import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-11-13 선고 90누5450 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-11-13_90누5450.md` (sha256 `418ecd5f5d532ca5…`).
원심: 서울고등법원 1990-05-18 선고 90구1436, precedent-kr `세무/하급심/서울고등법원_1990-05-18_90구1436.md` (sha256 `6b5c1d64157d8dbf…`).
문장 대장: `docs/gift45/ledger/90누5450.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu5450

namespace I1

/-!
## 쟁점 90누5450-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s8] 원문: "증여로 볼 수 없다고 판단하고 있는바, 기록에 의하여 살펴보면, 원심의 위와 같은 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "농지인 위 각 부동산" -/
  f3 : w.asset = .land
  /-- [s8] 원문: "원고들 앞으로 각 소유권이전등기를 경료하는 한편" -/
  f4 : w.record = .landRegistry
  /-- [원심 서울고등법원 1990-05-18 선고 90구1436 · a9] 원문: "1985.8.28. 원고 박봉철 명의로, 위 목록 제15 내지 제27 기재의 각 토지에 관하여는 같은날 원고 이순무 명의로, 위 목록 제28 내지 제42 기재 각 토지에 관하여는 같은해 9.2. 원고 천성호명의로"
  상급심이 수긍함: [s8] "원심의 위와 같은 사실인정과 판단은 정당하고" -/
  f5 : w.regDate = some 19850828 ∨ w.regDate = some 19850902
  /-- [s8] 원문: "농지개혁법상 사단법인인 소외 구락부 명의로는 농지인 위 각 부동산의 소유권이전등기를 받을 수 없는 관계로 그 판시와 같이 자회사인 한양관광주식회사의 직원인 소외인에게 명의신탁하여 소유권이전등기를 경료하였다가 위 소외인의 퇴사로 같은 회사의 직원인 원고들 개인에게 명의신탁하여 원고들 앞으로 각 소유권이전등기를 경료하는" -/
  f6 : w.lentBecause = .legalBar

theorem holding (w : World) (hf : Findings w) : Excepted w := by
  have hH : Has w 3474 19820101 ∧ Lacks w 4283 19910101 := by
    rcases hf.f5 with h | h <;> constructor <;> simp [Has, Lacks, hf.f1, hf.f2, h]
  exact Or.inr (Or.inr (Or.inr (Or.inr ⟨hH.1, hH.2, Or.inr (Or.inl hf.f6)⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry
    regDate := some 19850828
    lentBecause := .legalBar }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu5450
