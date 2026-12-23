import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1995-12-26 선고 95누3589 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-12-26_95누3589.md` (sha256 `b444068a6d594687…`).
문장 대장: `docs/cit52/ledger/95누3589.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C95Nu3589

namespace I1

/-!
## 쟁점 95누3589-1 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다
[s21] 원문: "제9호 소정의 부당행위계산에 해당한다고도 볼 수 없다고 할 것이다"

**미증명** (rule_gap): 법원은 이자 약정(지체 시 단자회사 금리 가산)이 있어 무상대여로 볼 수 없고, 약정이율이 경제적 합리성을 무시할 정도로 낮다는 점에 관한 과세관청의 주장·입증이 없다는 이유로 부인하지 않았다. 규칙에는 주장·입증책임이 없어 '시가보다 낮지 않다'거나 '경제적 합리성이 있다'는 전제를 얻을 수 없다(법원도 그렇게 인정하지는 않았다). s33의 '정당한 사유'는 증자소득공제 배제(가지급금) 쟁점의 판단이라 부당행위계산의 경제적 합리성 전제로 쓰지 않았다. 약정이율의 수치도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "구 법인세법시행령(1991. 12. 31. 대통령령 제13541호로 개정되기 전의 것) 제47조 제1항" -/
  f1 : w.decreeBefore = some 13541
  /-- [s32] 원문: "원고 회사에 도급을 한 공사대금을 계약상의 약정기일에 지급하지 못하고" -/
  f2 : w.form = .nonCollection
  /-- [s16] 원문: "원고 회사는 그 출자자인 소외 세계기독교통일신령협회 유지재단과의 사이에 이 사건 공사도급계약을 체결함에 있어서" -/
  f3 : ∃ h : Holding, Tie.shareholder h ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고 회사가 특수관계자인 위 재단으로부터" -/
  a1 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 13541
    form := .nonCollection
    tiesFromTaxpayer := [.shareholder {}] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨{}, by simp [model]⟩⟩, ⟨Or.inl ⟨.shareholder {}, by simp [model], ?_⟩⟩⟩
  simp [TieQualifies, NotSmall, UnlistedSmallOff, Art2Off, decreeLacks, model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C95Nu3589
