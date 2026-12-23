import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1986-11-25 선고 85누677 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-11-25_85누677.md` (sha256 `c615584b8c17172a…`).
문장 대장: `docs/gift45/ledger/85누677.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C85Nu677

namespace I1

/-!
## 쟁점 85누677-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "명의신탁이 인정되는지 여부 기타 주택자금제공의 법적성질 등을 심리판단하지 아니한 것은"

**미증명** (court_undetermined): 대법원은 처가 낸 자금에 해당하는 지분을 원고에게 명의신탁한 것이라고 '볼 여지가 있고, 만약 명의신탁이 인정된다면' 증여로 간주해야 한다고만 하고(s16), 명의신탁 여부를 심리하지 않았다는 이유로 파기환송했다(s17). 실질소유자와 명의자가 다른지(ownerDiffers)에 관한 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "상속세법 (1981.12.31 법률 제3474호로 개정된 것) 제32조의2 제1항" -/
  f2 : w.lawAs = some 3474
  /-- [s8] 원문: "이 사건 주택" -/
  f3 : w.asset = .building
  /-- [s8] 원문: "원고명의로 소유권이전등기를 경료함에 있어서" -/
  f4 : w.record = .landRegistry
  /-- [s8] 원문: "1983.3.24 이 사건 주택을 금 77,000,000원에 매수하여 같은해 5.30 원고명의로 소유권이전등기를 경료" -/
  f5 : w.regDate = some 19830530

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Has w 3474 19820101 ∧ Target w ∧ Recorded w := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Has, hf.f1, hf.f2]
  · simp [Target, hf.f3, Lacks, hf.f1, hf.f5]
  · simp [Recorded, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawAs := some 3474
    regDate := some 19830530
    asset := .building
    record := .landRegistry }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C85Nu677
