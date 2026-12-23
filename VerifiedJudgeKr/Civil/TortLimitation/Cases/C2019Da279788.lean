import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2023-03-16 선고 2019다279788 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2023-03-16_2019다279788.md` (sha256 `35fbd875d3f979a4…`).
문장 대장: `docs/tort766/ledger/2019다279788.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2019Da279788

namespace I2

/-!
## 쟁점 2019다279788-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s26] 원문: "원고 2, 원고 3, 원고 4가 국가의 불법행위 때문에 생긴 권리를 행사할 수 없는 장애사유가 있어 소멸시효가 완성되지 않았다고 보는 것이 타당하므로"

**미증명** (rule_gap): 대법원은 단기소멸시효가 '손해 및 가해자를 안 날'에 더하여 민법 제166조 제1항의 '권리를 행사할 수 있는 때'가 도래해야 진행한다는 법리(s21-s23)로, 긴급조치 제9호 관련 법률적·제도적 변화 전에는 권리를 행사할 수 없는 장애사유가 있어 시효가 완성되지 않았다고 보았다(s26, s39). 규칙의 ShortRunOut은 knewOn만으로 기산하고 '권리를 행사할 수 있는 때'를 요건으로 두지 않는다(rules_notes: 법률상·사실상 장애에 따른 기산점 다툼은 다루지 않음). 대법원은 안 날이 언제인지는 판단하지 않았고(원심의 '가혹행위 당시 인식' 판단을 뒤집은 구절이 없다), 장애가 해소된 날도 특정하지 않아 knewOn·barLiftedOn 전제로 받을 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2017. 9. 21. 그에 동의하지 않고 이 사건 소를 제기하여" -/
  f1 : w.claimDate = some 20170921
  /-- [s15] 원문: "원고 1이 불법행위를 당함으로써 생긴 정신적 손해에 대한 위자료를 청구하였다" -/
  f2 : w.basis = .tort
  /-- [s26] 원문: "국가의 불법행위 때문에 생긴 권리" -/
  f3 : w.debtor = .state

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20170921
    debtor := .state }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2019Da279788
