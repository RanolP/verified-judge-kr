import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 2002-11-08 선고 99다58136 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2002-11-08_99다58136.md` (sha256 `bc9ca9104d4de2d6…`).
문장 대장: `docs/sale573/ledger/99다58136.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C99Da58136

namespace I1

/-!
## 쟁점 99다58136-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s42] 원문: "이 사건의 소는 위 제척기간이 경과하기 전에 제기된 것이라고 본 것은 수긍이 가고"

**미증명** (vocab_gap): 법원이 받아들인 원심 인정은 "원시적 이행불능사실을 이 사건 소를 제기한 후 조사과정에서 비로소 알게 되었다"(s23)는 선후 관계뿐이고, 소 제기일도 안 날도 적혀 있지 않다. World의 기간 어휘는 날짜로만 적으므로 "소 제기 뒤에 알았다"를 옮길 수 없다. 날짜를 지어내거나 "기간 안에 제기했다"는 결론을 전제로 받지 않았다(뒤의 것은 순환).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고가 원고들에게 등기를 마쳐 준 공유대지면적은 아파트의 평형에 따라 공고된 공유대지면적보다 2.98㎡ 내지 4.92㎡씩 감소된 것이어서" -/
  f1 : w.basis = some .shortage
  /-- [s11] 원문: "같은 해 7. 15.과 같은 달 16.에 걸쳐서 피고와의 사이에 공고된 분양가격으로 각 아파트 분양계약을 체결한 다음" -/
  f2 : w.contracted = ⟨some 19870715, some 19870716⟩
  /-- [s23] 원문: "원고들은 당초 대지면적 부족사실을 몰랐으므로" -/
  f3 : w.goodFaith = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .shortage
    contracted := ⟨some 19870715, some 19870716⟩
    goodFaith := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C99Da58136
