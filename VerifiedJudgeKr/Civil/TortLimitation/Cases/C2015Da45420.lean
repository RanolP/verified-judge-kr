import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2018-11-29 선고 2015다45420 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2018-11-29_2015다45420.md` (sha256 `d7d96dd4e07e1958…`).
문장 대장: `docs/tort766/ledger/2015다45420.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2015Da45420

namespace I4

/-!
## 쟁점 2015다45420-4 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s21] 원문: "피고의 소멸시효 완성 주장을 배척한 원심의 결론은 수긍할 수 있다"

**미증명** (no_facts): 판결문에는 원심이 '그 판시와 같은 이유로' 시효 완성 주장을 권리남용으로 보았다는 소개(s20)와 '원심의 결론은 수긍할 수 있다'(s21)는 문장만 있다. 권리남용의 어느 유형인지, 장애사유가 언제 해소되었는지, 소 제기일이 언제인지를 말하는 구절이 없다. s20의 '현저히 부당하여'는 원심 판단이고 대법원은 그 이유가 아니라 결론만 수긍했으므로 w.grosslyUnfair를 이 법원의 판단 전제로 받지 않았다(받으면 결론을 그대로 되풀이하는 것에 가깝다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "일본 기업의 반인도적인 불법행위를 전제로 하는 강제동원 피해자의 일본 기업에 대한 위자료청구권" -/
  f1 : w.basis = .tort
  /-- [s16] 원문: "일본 기업에 대한 위자료청구권" -/
  f2 : w.debtor = .privateParty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.TortLimitation.Cases.C2015Da45420
