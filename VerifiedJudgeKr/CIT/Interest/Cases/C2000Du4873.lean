import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2001-08-24 선고 2000두4873 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-08-24_2000두4873.md` (sha256 `9bc458bbb8ab5f57…`).
문장 대장: `docs/cit28/ledger/2000두4873.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2000Du4873

namespace I1

/-!
## 쟁점 2000두4873-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "부동산매매업에 대한 법리를 오해하여"

**미증명** (court_undetermined): 대법원은 분양매출을 부동산매출액에 넣어야 한다고만 하여 원심을 파기했고, 취득 후 2년 경과 여부(취득일)는 판단하지 않았으며 판결문에 취득일이 없다. 옛 값 unlawful과 다르다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "총수입 금 13,538,766,591원" -/
  f1 : w.totalRevenue3y = some 13538766591
  /-- [s11] 원문: "주택신축분양수입금이 총수입금의 88.4%에 상당하는 금 11,967,993,095원" -/
  f2 : w.buildingSales3y = some 11967993095

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : MainDealer w := by
  exact ⟨13538766591, hf.f1, by simp [hf.f2]; omega⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    totalRevenue3y := some 13538766591
    buildingSales3y := some 11967993095 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2000Du4873
