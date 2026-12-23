import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2008-06-03 선고 2007구단10689 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2008-06-03_2007구단10689.md` (sha256 `00a96c5fc73bc1fe…`).
문장 대장: `docs/pit_onehouse/ledger/2007구단10689.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2007GuDan10689

namespace I1

/-!
## 쟁점 2007구단10689-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s36] 원문: "이 사건 주택은 그 연면적이 264㎡ 이상이어서 고급주택에 해당하므로"

**미증명** (no_facts): Luxury w의 단독주택 요건 가운데 기준시가(stdValue) 4,000만 원 이상을 인정한 구절이 없다(기준시가는 법령을 옮긴 s32에만 나온다). 이 사건 주택이 단독주택이라는 것(detached)도 법령 문장(s32)의 요건으로만 나오고 사실로 적은 구절이 없다. 법률·시행령 버전, 실지거래가액 6억 원 초과, 연면적 264㎡ 이상만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 소득세법(2002. 12. 18. 법률 제6781호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 6781
  /-- [m4] 원문: "구 소득세법 시행령(2002. 10. 1. 대통령령 제17751호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 17751
  /-- [s12] 원문: "연면적 268.17㎡의 건물(이하 ‘이 사건 주택’이라 하고, 위 토지와 합하여 ‘이 사건 부동산’이라 한다)" -/
  f3 : w.subject = .house
  /-- [s12] 원문: "증여받은 다음 2002. 12. 30." -/
  f4 : w.transfer = some 20021230
  /-- [s13] 원문: "소외 2 외 1인에게 10억 3,000만 원에 양도하고" -/
  f5 : w.price = some 1030000000
  /-- [s10] 원문: "원고는 2002. 4. 9. 남편" -/
  f6 : w.acquired = some 20020409
  /-- [s12] 원문: "증여받은 다음" -/
  f7 : w.rebuilt = false
  /-- [s12] 원문: "대 289.5㎡" -/
  f8 : w.siteArea = some 28950

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s36] 원문: "이 사건 주택은 그 연면적이 264㎡ 이상이어서" -/
  a1 : ∃ f, w.floorArea = some f ∧ 26400 ≤ f

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LawOff w 6781 20030101 ∧ ∃ p, w.price = some p ∧ LuxPrice w p ∧ ∃ f, w.floorArea = some f ∧ 26400 ≤ f := by
  refine ⟨by simp [LawOff, hf.f1, hf.f4], 1030000000, hf.f5, ?_, ha.a1⟩
  refine Or.inr (Or.inr (Or.inr ⟨by simp [On, hf.f2, hf.f4], by decide⟩))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6781
    decreeBefore := some 17751
    transfer := some 20021230
    price := some 1030000000
    acquired := some 20020409
    siteArea := some 28950
    floorArea := some 26817 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨⟨26817, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2007GuDan10689
