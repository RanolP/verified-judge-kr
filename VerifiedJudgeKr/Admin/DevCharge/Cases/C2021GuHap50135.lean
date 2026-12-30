import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 청주지방법원 2021-12-16 선고 2021구합50135 (학교용지 부담금 부과처분 취소(학교 용지 수요 증가))

원문: precedent-kr `일반행정/하급심/청주지방법원_2021-12-16_2021구합50135.md` (sha256 `e351484ac9e14a96…`).
문장 대장: `docs/devcharge5/ledger/2021구합50135.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2021GuHap50135

namespace I1

/-!
## 쟁점 2021구합50135-1 — 검증용(사후 검증)

법원의 결론: 학교용지부담금을 부과할 수 있다(또는 다툰 요건을 갖췄다)
[s48] 원문: "이 사건 처분이 재량권의 한계를 벗어난 위법이 있다고 보기 어렵다"

**미증명** (rule_gap): 다툰 것은 취학 인구 감소에 따른 면제(제5조 제5항 제2호)와 재량권 일탈·남용인데 규칙에 없다. 사업시행인가일과 분양공고 승인일, 기부채납 여부를 말한 구절도 없어 SchoolLevy를 채우지 못한다(2019. 9. 23.은 변경인가일이라 쓰지 않았다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "도시 및 주거환경정비법에 의하여 설립된 재건축정비사업조합" -/
  f1 : w.schoolAct = some .added2002
  /-- [s13] 원문: "748세대 규모의 공동주택을 건축,공급하는 내용의 주택재건축사업" -/
  f2 : w.households = some 748
  /-- [s13] 원문: "주택재건축사업" -/
  f3 : w.renewalOrUrbanDev = some true
  /-- [s31] 원문: "이 사건 사업으로 증가되는 가구 수는446세대이고" -/
  f4 : w.householdsIncreased = some true
  /-- [s14] 원문: "원고는 이 사건 사업으로 신축되는 공동주택에 관한 일반분양을 완료한 후" -/
  f5 : w.schoolPayer = some .seller
  /-- [s14] 원문: "공동주택에 관한 일반분양을 완료한 후" -/
  f6 : w.unitKind = some .general
  /-- [s15] 원문: "2020. 6. 26.원고에게" -/
  f7 : w.schoolImposed = some 20200626

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ ExcludedUnits w ∧ w.schoolPayer = some .seller ∧ ∃ n, w.households = some n ∧ 300 ≤ n := by
  exact ⟨by simp [ExcludedUnits, NoIncreaseRenewal, hf.f4, hf.f6], hf.f5, 748, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schoolAct := some .added2002
    households := some 748
    renewalOrUrbanDev := some true
    householdsIncreased := some true
    schoolPayer := some .seller
    unitKind := some .general
    schoolImposed := some 20200626 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2021GuHap50135
