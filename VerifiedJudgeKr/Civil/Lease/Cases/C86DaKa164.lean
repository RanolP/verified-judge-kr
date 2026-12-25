import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1987-03-24 선고 86다카164 (전세금)

원문: precedent-kr `민사/대법원/대법원_1987-03-24_86다카164.md` (sha256 `c236fd2cc0489f95…`).
문장 대장: `docs/lease3/ledger/86다카164.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C86DaKa164

namespace I1

/-!
## 쟁점 86다카164-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s14] 원문: "전소유자로부터 그 일부를 임차한 원고에 대한 관계에서는 그 주택의 양수인으로서 임대인의 지위를 승계하였다고 보는 것이 상당하다"

**미증명** (rule_gap): 법원이 판단한 것은 미등기 무허가건물을 넘겨받아 사실상 소유자로서 권리를 행사하는 사람도 (구) 제3조 제2항의 임차주택 양수인으로서 임대인의 지위를 승계한다는 점이다. 규칙에는 임대인 지위의 승계도, 소유권이전등기 없는 사실상 소유자를 양수인으로 보는 법리도 없다(상대방이 양수인인지는 법원의 평가여서 rival 사실로 옮길 수 없다). 또 임차인의 인도·주민등록은 원고가 내세운 내용으로만 소개되고(s8) 날짜가 없으며, 피고가 건물을 넘겨받은 날도 없어 OppRequisites·Perfected의 요건을 채울 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "전소유자로부터 그 일부를 임차한 원고" -/
  f1 : w.leased = true
  /-- [s14] 원문: "전소유자로부터 그 일부를 임차한 원고" -/
  f2 : w.lessor = .owner

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C86DaKa164
