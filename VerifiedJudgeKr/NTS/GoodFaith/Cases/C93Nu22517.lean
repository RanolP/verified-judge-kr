import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1994-03-22 선고 93누22517 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-03-22_93누22517.md` (sha256 `9871a82642dfdf33…`).
문장 대장: `docs/nts15/ledger/93누22517.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C93Nu22517

namespace I1

/-!
## 쟁점 93누22517-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s12] 원문: "이것만 가지고 위법하다고 할 수는 없다"

**미증명** (other): [범위] s12의 "이것만 가지고 위법하다고 할 수는 없다"는 면세사업자 등록에 관한 것만을 본 중간 설시다. s13은 등록증을 받은 뒤 상당한 기간 안내·지도·독촉·부과처분이 없었다면 원고가 면세사업자라고 믿을 여지가 있다고 하고, s14는 국세청장 회신을 신뢰했다는 사정이 그와 같다면 처분이 신의성실의 원칙에 위배된다고 하며, s15·s16에서 원심을 파기환송했다. ¬ AuthorityBreach는 reliedActs를 등록 하나로 닫아야만 서는데 s13~s16의 사정을 넣으면 결론이 달라진다(반대 결론은 93누22517-2). 부분 증명도 두지 않는다. 견해표명이 없다는 명제 역시 같은 닫힘에 기댄다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "면세사업자용 사업자등록증을 교부한 것임을 알 수 있는" -/
  f1 : w.reliedActs = [.bizRegistration]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.bizRegistration] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93누22517-2 — hold-out(사후 검증)

법원의 결론: 원칙 위반이다
[s14] 원문: "신의성실의 원칙에 위배된다고 보는 것이 상당하다"

**미증명** (other): [순환] 견해표명과 귀책사유가 다툼이고 판단을 묶기만 한다. 신뢰해 등록했다는 것은 "하였다는 것인바, 사정이 그와 같다면"이라는 조건으로만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "국세청장이 원고 사업장에서의 위와 같은 훈련교육용역의 제공이 사업경영상담업에 해당하는 것으로 본다는 회신을 동종의 인근사업자에게 한 사실" -/
  f1 : w.reliedActs = [.reply]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "공적인 견해를 명시적으로 표명한 것에 다름 아니고" -/
  a1 : w.expressesView .reply
  /-- [s14] 원문: "귀책사유가 있다고 하기도 어려울 것" -/
  a2 : w.noFault

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.reply]
    expressesView := fun _ => True
    noFault := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C93Nu22517
