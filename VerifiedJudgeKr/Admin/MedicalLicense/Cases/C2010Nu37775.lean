import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울고등법원 2011-04-08 선고 2010누37775 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/하급심/서울고등법원_2011-04-08_2010누37775.md` (sha256 `5b932d78d1cc292b…`).
문장 대장: `docs/med66/ledger/2010누37775.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2010Nu37775

namespace I1

/-!
## 쟁점 2010누37775-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s94] 원문: "이 사건 처분의 처분사유는 모두 인정되므로"

**미증명** (vocab_gap): 순환: 계약이 정당한 연구용역인지 제품 사용의 대가인지, 회식지원비가 사교적 의례의 범위인지가 다투어졌다. 이를 받는 술어는 dignityHarm(품위손상)뿐이라 법원의 결론을 전제로 받게 된다. 내부 문건의 목적 기재, 간호사의 증례보고서 작성, 조영제 선택 권한 같은 밑사실을 담을 원자 필드가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2009. 3. 4. 원고에 대하여" -/
  f1 : w.dispDate = some 20090304
  /-- [s21] 원문: "제53조 제1항 제1호" -/
  f2 : w.ground = some .dignity
  /-- [s15] 원문: "합계 3,000만 원을 받았다" -/
  f3 : w.actor = some .self
  /-- [s15] 원문: "2005. 9. 1. 1,000만 원" -/
  f4 : w.actDate = some 20050901

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OwnAct w := by
  exact Or.inl hf.f3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20090304
    ground := some .dignity
    actor := some .self
    actDate := some 20050901 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010누37775-2 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용하지 않았다
[s103] 원문: "이 사건 처분이 지나치게 가혹하여 재량권을 일탈·남용한 것이라고 할 수 없다"

**미증명** (rule_gap): 재량권 일탈·남용은 제반 사정의 종합 판단이어서 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2009. 3. 4. 원고에 대하여" -/
  f1 : w.dispDate = some 20090304
  /-- [s21] 원문: "제53조 제1항 제1호" -/
  f2 : w.ground = some .dignity

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20090304
    ground := some .dignity }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010누37775-3 — 검증용(사후 검증)

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s98] 원문: "중앙의료심사조정위원회의 심의결정을 거치지 않았다고 하여 위법하다고 할 수 없으므로"

**미증명** (rule_gap): 품위손상 여부에 의심이 있을 때의 위원회 심의(구 시행령 제21조 제2항)라는 절차 요건은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2009. 3. 4. 원고에 대하여" -/
  f1 : w.dispDate = some 20090304
  /-- [s21] 원문: "제53조 제1항 제1호" -/
  f2 : w.ground = some .dignity

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20090304
    ground := some .dignity }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.MedicalLicense.Cases.C2010Nu37775
