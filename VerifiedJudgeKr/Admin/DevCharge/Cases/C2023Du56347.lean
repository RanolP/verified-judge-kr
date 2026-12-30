import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2024-09-27 선고 2023두56347 (학교용지부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2024-09-27_2023두56347.md` (sha256 `7a6b0ac385c5fc85…`).
문장 대장: `docs/devcharge5/ledger/2023두56347.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2023Du56347

namespace I1

/-!
## 쟁점 2023두56347-1 — 검증용(사후 검증)

법원의 결론: 학교용지부담금을 부과할 수 있다(또는 다툰 요건을 갖췄다)
[s33] 원문: "이 사건 공동주택을 분양한 원고에게 학교용지부담금을 부과·징수할 수 있다"

**미증명** (no_facts): 분양공고 승인일, 분양분의 종류(제5조 제1항 단서 각 호에 해당하지 않는지), 기부채납 여부를 말한 구절이 없어 SchoolLevy를 다 채우지 못한다. 토지 조성은 도시개발사업 시행자가 했더라도 공동주택을 분양한 자에게 부과할 수 있다는 다툰 법리와 이중부과·재량 판단도 규칙에 따로 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "주택법 제16조에 따라 창원시 의창구" -/
  f1 : w.schoolAct = some .original
  /-- [s17] 원문: "2015. 5. 8. 주택법 제16조에 따라" -/
  f2 : w.schoolApproval = some 20150508
  /-- [s17] 원문: "총 1,034세대 규모의 공동주택" -/
  f3 : w.households = some 1034
  /-- [s47] 원문: "원고가 이 사건 공동주택을 분양함으로써" -/
  f4 : w.schoolPayer = some .seller
  /-- [s19] 원문: "2020. 10. 6. 원고에게" -/
  f5 : w.schoolImposed = some 20201006

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ListedProject w ∧ w.schoolPayer = some .seller ∧ ∃ n, w.households = some n ∧ 300 ≤ n := by
  refine ⟨?_, hf.f4, 1034, hf.f3, by decide⟩
  simp only [ListedProject, hf.f1]
  exact ⟨_, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schoolAct := some .original
    schoolApproval := some 20150508
    households := some 1034
    schoolPayer := some .seller
    schoolImposed := some 20201006 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2023Du56347
