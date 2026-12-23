import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1998-07-10 선고 98다7001 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1998-07-10_98다7001.md` (sha256 `92ed6df7fda04071…`).
문장 대장: `docs/tort766/ledger/98다7001.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C98Da7001

namespace I2

/-!
## 쟁점 98다7001-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s16] 원문: "소멸시효가 이미 완성되었다는 피고의 항변을 배척한 것은 정당하고"

**미증명** (rule_gap): 법원은 안 날이 언제인지를 판단하지 않았다. 다른 법령에 따른 보상을 받을 수 없음이 판명될 때까지는 법률상 장애가 있어(민법 제166조 제1항) 3년 시효가 1996. 3. 7.경부터 진행한다고 보았고, 그래서 1996. 9. 18. 제기된 이 사건 소가 3년 내라고 했다(s15, s16). 규칙의 ShortRunOut은 '손해 및 가해자를 안 날'(knewOn)부터만 세고, 법률상 장애가 없어진 때부터 센다는 법리를 담고 있지 않다(rules_notes '규칙이 다루지 않는 것'). 1996. 3. 7.경을 knewOn으로 받으면 구절이 말하지 않는 판단을 넣게 된다. 또 원고들은 1993. 6. 7. 같은 청구로 전소를 제기했다가 패소 확정되었는데(s10), claimDate는 '가장 이른 재판상 청구일'이어서 이 사건 소 제기일(1996. 9. 18.)을 그대로 옮길 수 없고, 기각된 재판상 청구(제170조)를 다루는 어휘도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고 산하 군부대에서 복무하다가" -/
  f1 : w.debtor = .state
  /-- [s16] 원문: "국가배상법 제2조 제1항 본문에 기한 손해배상청구권" -/
  f2 : w.basis = .tort

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .tort
    debtor := .state }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C98Da7001
