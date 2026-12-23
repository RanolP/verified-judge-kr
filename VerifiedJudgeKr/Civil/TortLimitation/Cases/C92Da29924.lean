import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1992-12-08 선고 92다29924 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1992-12-08_92다29924.md` (sha256 `5e7d5799c7a53d5f…`).
문장 대장: `docs/tort766/ledger/92다29924.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C92Da29924

namespace I2

/-!
## 쟁점 92다29924-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s25] 원문: "결국 피고의 소멸시효항변은 이유 없음이 기록상 명백하므로"

**미증명** (no_facts): 대법원은 안 날에 관한 원심 판단(1990. 3. 27. 감정결과 고지 시)을 잘못이라고 하면서 안 날을 정하지 않았고(s22, s23), 소 제기에 따른 중단의 효력이 채권 전부에 미친다는 이유만으로 항변을 배척했다(s24, s25). ¬ Lapsed w에는 안 날·불법행위를 한 날이 권리행사일 전 3년(10년) 안이라는 판단이 필요한데 그런 구절이 없다(사고일 1985. 9. 20.은 사실로 인정되었으나 그날이 '불법행위를 한 날'이라거나 그 전에는 알 수 없었다는 판단 문장이 없다). 권리행사일도 옮기지 않았다: 소장 일자(1986. 8. 5.)는 원심이 소개한 피고의 항변 내용 안에만 나오고(s20), 이 쟁점의 확장청구 부분(1991. 8. 29. 청구취지확장)이 소장 제출로 행사되었다고 보는 것은 사실이 아니라 대법원의 법적 판단(s24)이다. 일부청구의 소 제기에 따른 중단이 채권 전부에 미친다는 법리는 규칙에 없다(Interrupted는 승인·최고만 다룬다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "위 소외 2의 의료상 과실로 인하여 원고들이 입은 손해에 대하여 피고에게 사용자책임이 있는 것으로 판단하였음은 정당하고" -/
  f1 : w.basis = .tort

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C92Da29924
