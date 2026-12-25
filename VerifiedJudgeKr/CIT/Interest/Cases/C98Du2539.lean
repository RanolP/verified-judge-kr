import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1998-08-21 선고 98두2539 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-08-21_98두2539.md` (sha256 `769420525850e474…`).
문장 대장: `docs/cit28/ledger/98두2539.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C98Du2539

namespace I1

/-!
## 쟁점 98두2539-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s14] 원문: "임대 전용 부동산에 관한 법리를 오해하였거나 채증법칙을 위배하여"

**미증명** (rule_gap): 임대 전용 부동산(구 규칙 제18조 제21항 제8호)의 요건(직접 사용 10% 기준, 건물별 판단) 규칙이 없다. otherListed의 본문 요건은 거짓이라 부정 목표는 공허하게 성립하므로 증명하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "기숙사 건물이 임대에 제공된 바 없는 이상" -/
  f1 : w.ground = .otherListed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .otherListed }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98두2539-2 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s13] 원문: "임대 전용 부동산에 해당하는 부분은 실제로 임대에 제공된 공장 및 창고 건물에 한한다"

**미증명** (rule_gap): 임대 전용 부동산 요건 규칙이 없다. 차입금이 자기자본의 2배를 넘는 법인 요건(구 법 제18조의3 제2항)도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "공장 및 창고 건물은 원고가 공장을 이전한 후 모두 임대에 제공하거나 일시 빈 공간으로 남겨져" -/
  f1 : w.ground = .otherListed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .otherListed }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Interest.Cases.C98Du2539
