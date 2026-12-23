import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2026-08-12 선고 2026두30758 (경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-08-12_2026두30758.md` (sha256 `56ebf6424e35b2d7…`).
문장 대장: `docs/acq10/ledger/2026두30758.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2026Du30758

namespace I1

/-!
## 쟁점 2026두30758-1 — 검증용(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s16] 원문: "평가충당금의 산정이 적정하다고 볼 수 없는 이상 받아들일 수 없다고 판단한 것은 결론에 있어 정당하다"

**미증명** (no_facts): 판결문은 피고가 과세표준을 '이 사건 부동산의 취득원가를 기준으로 산정'했다고만 적는다. 그 가액이 법인 장부상 총가액에 지분을 곱한 금액이라는 것과 취득의제 당시(과점주주가 된 때)의 장부가액이라는 것을 말하는 인정사실 구절이 없다. 실제 쟁점(취득원가에서 평가충당금을 빼야 하는가, 그 산정을 믿을 수 있는가)은 규칙과 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2021. 12. 28. 법률 제18655호로 개정되기 전의 것) 제10조 제4항" -/
  f1 : w.lawBefore = some 18655
  /-- [s15] 원문: "이 사건 부동산의 간주취득세 과세표준" -/
  f2 : w.cause = some .majorShareholder

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 18655
    cause := some .majorShareholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2026Du30758
