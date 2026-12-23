import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1988-03-22 선고 87누881 (등록세등 부과 처분 취소)

원문: precedent-kr `세무/대법원/대법원_1988-03-22_87누881.md` (sha256 `6ba0c73814c6ae9a…`).
문장 대장: `docs/metro13/ledger/87누881.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C87Nu881

namespace I1

/-!
## 쟁점 87누881-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s24] 원문: "원심의 위 사실인정과 판단은 앞서 본 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): (1) 지점: 등기일(1984. 8. 20.)이 대통령령 제11399호 시행 후여서 규칙의 BranchOk는 세법상 등록된 사업장(또는 비과세·면제대상 사업장)일 것을 요구하는데, 판결문에는 예식장의 사업자등록에 관한 구절이 없다(영업허가와 직원 상주만 인정). (2) 범위: 설치 이전 취득분(1984. 4. 6. 이후)에 규칙은 설치와 관련하여 취득했다는 판단(related, 2005두4205 등의 법리)을 요구하는데, 이 판결은 '사업에 사용되는 부분인가 아닌가를 불문하고' 설치 이전에 취득하는 일체의 등기를 중과할 수 있다고 했을 뿐 관련성을 말하는 구절이 없다(임대 부분까지 중과를 인정했다). (3) 지점 설치일도 따로 적혀 있지 않다(영업허가일 1984. 10. 12.만 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "지방세법 제138조 제1항 제3호 소정의 지점의 설치에 따른 부동산등기에 해당하여 중과세요건을 갖추고 있다고 판단하고 있는바" -/
  f1 : w.basis = .metroCorp
  /-- [s24] 원문: "지방세법 제138조 제1항 제3호 소정의 지점의 설치에 따른 부동산등기에 해당하여 중과세요건을 갖추고 있다고 판단하고 있는바" -/
  f2 : w.tax = .registration
  /-- [s24] 원문: "지방세법 제138조 제1항 제3호 소정의 지점의 설치에 따른 부동산등기에 해당하여 중과세요건을 갖추고 있다고 판단하고 있는바" -/
  f3 : w.eventKind = .branch
  /-- [s22] 원문: "1984.7.3 서울 도봉구 미아동 310의 4 지상에 지하 1층, 지상 7층의 이 사건 건물을 축조하여 같은 해 8.20 위 건물에 관하여 소유권보존등기를 마치고 같은 해 10,12 위 건물의 3층에서 5층까지를 사업장으로 하여 예식장영업허가를 얻어 동소에 원고회사 직원 소외 정 용환 외 5인을 상주시켜 예식장영업을 경영하는 한편" -/
  f4 : w.eventPlace = some .seoul
  /-- [s22] 원문: "1984.7.3 서울 도봉구 미아동 310의 4 지상에 지하 1층, 지상 7층의 이 사건 건물을 축조하여 같은 해 8.20 위 건물에 관하여 소유권보존등기를 마치고" -/
  f5 : w.propPlace = some .seoul
  /-- [s22] 원문: "1984.7.3 서울 도봉구 미아동 310의 4 지상에 지하 1층, 지상 7층의 이 사건 건물을 축조하여 같은 해 8.20 위 건물에 관하여 소유권보존등기를 마치고" -/
  f6 : w.acqDate = some 19840703
  /-- [s22] 원문: "1984.7.3 서울 도봉구 미아동 310의 4 지상에 지하 1층, 지상 7층의 이 사건 건물을 축조하여 같은 해 8.20 위 건물에 관하여 소유권보존등기를 마치고" -/
  f7 : w.regDate = some 19840820
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.decreeBefore = none
  /-- [m2] 원문: "동법시행령(1984.4.6.대통령령 제11399호) 제102조 제2항" -/
  f9 : w.decreeAsOf = some 11399
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.lawBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "위 시행령 제102조 제2항 소정의 지점에 해당하고" -/
  a1 : w.branchSubstance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (∃ p, w.eventPlace = some p ∧ InMetro w p) ∧ w.branchSubstance ∧ PropOk w ∧ On w 11399 19840406 := by
  refine ⟨⟨.seoul, hf.f4, by simp [InMetro]⟩, ha.a1, ⟨.seoul, hf.f5, by simp [InMetro], fun _ => rfl⟩, by simp [decreeHas, hf.f8], Or.inl ⟨19840820, by simp [taxDate, hf.f2, hf.f7], by decide⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    eventPlace := some .seoul
    propPlace := some .seoul
    acqDate := some 19840703
    regDate := some 19840820
    decreeAsOf := some 11399
    branchSubstance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C87Nu881
