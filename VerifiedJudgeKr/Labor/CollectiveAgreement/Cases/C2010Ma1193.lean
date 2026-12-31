import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2011-05-06 선고 2010마1193 (가처분이의)

원문: precedent-kr `민사/대법원/대법원_2011-05-06_2010마1193.md` (sha256 `a7ab69c40d4ce9cc…`).
원심: 서울고등법원 2010-07-23 선고 2010라857, precedent-kr `민사/하급심/서울고등법원_2010-07-23_2010라857.md` (sha256 `4176b08d8d7212d8…`).
문장 대장: `docs/cba32/ledger/2010마1193.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2010Ma1193

namespace I1

/-!
## 쟁점 2010마1193-1 — 검증용(사후 검증)

법원의 결론: 그 노동조합은 사용자에게 단체교섭을 요구할 권리가 있다
[s19] 원문: "산업별·직종별·지역별 단위노동조합이 가지는 고유한 단체교섭권이나 단체협약 체결권이 제한된다고 할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: before_single_channel, extension_no_limit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2010-07-23 선고 2010라857 · a24] 원문: "채권자가 직접 2010. 2. 12. 채무자에게 단체교섭을 요구하였으나"
  상급심에서 파기·배척되지 않음: 원심이 기록상 소명되는 사실로 인정했고(a18) 재항고이유로 다투어지지 않음 -/
  f1 : w.demandOn = some 20100212
  /-- [s9] 원문: "채권자는 전국의 언론 산업 및 관련 사업 근로자 등을 그 조직대상으로 한 초기업적인 산업별 단위노동조합이고" -/
  f2 : w.industrialUnion = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "독자적으로 단체교섭 및 단체협약체결 능력을 가지고 있다고 할 수 없으므로" -/
  a1 : w.branchIndependent = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : BargainingDespiteExtension w := by
  exact fun _ => ⟨⟨_, hf.f1, by decide⟩, hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    demandOn := some 20100212
    industrialUnion := some true
    branchIndependent := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010마1193-2 — 검증용(사후 검증)

법원의 결론: 그 노동조합은 사용자에게 단체교섭을 요구할 권리가 있다
[s15] 원문: "사용자는 구 노조법 부칙 제5조 제3항 등을 근거로 각 노동조합과의 단체교섭을 연기하거나 거부하는 것을 정당화할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: before_single_channel
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2010-07-23 선고 2010라857 · a24] 원문: "채권자가 직접 2010. 2. 12. 채무자에게 단체교섭을 요구하였으나"
  상급심에서 파기·배척되지 않음: 원심이 기록상 소명되는 사실로 인정했고(a18) 재항고이유로 다투어지지 않음 -/
  f1 : w.demandOn = some 20100212
  /-- [s9] 원문: "채권자는 전국의 언론 산업 및 관련 사업 근로자 등을 그 조직대상으로 한 초기업적인 산업별 단위노동조합이고" -/
  f2 : w.industrialUnion = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "독자적으로 단체교섭 및 단체협약체결 능력을 가지고 있다고 할 수 없으므로" -/
  a1 : w.branchIndependent = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : SeparateBargaining w := by
  exact ⟨⟨_, hf.f1, by decide⟩, hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    demandOn := some 20100212
    industrialUnion := some true
    branchIndependent := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2010Ma1193
