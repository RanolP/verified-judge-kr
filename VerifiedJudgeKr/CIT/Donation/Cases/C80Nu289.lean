import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1981-03-10 선고 80누289 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1981-03-10_80누289.md` (sha256 `d28240786cda8d9c…`).
문장 대장: `docs/cit25/ledger/80누289.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C80Nu289

namespace I1

/-!
## 쟁점 80누289-1 — hold-out(사후 검증)

법원의 결론: 처분이 옳다(쟁점 부분)
[s20] 원문: "원고의 주장을 배척한 원심조처는 정당하고"

이 판결이 스스로 세운 법리로 증명함: gov_relay
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고는 동년 9.30 위 사단법인에게 “봉산사” 건축비로 금 59,000,000원을 기증한 것이고" -/
  f1 : w.recipientIsGov = some false
  /-- [s15] 원문: "위 사단법인은 동 기부금을 포함한 금 4억여만원을 투입, 위 공사를 추진하였으나" -/
  f2 : w.sameAssetRelayed = some false

theorem holding (w : World) (hf : Findings w) : NotStatutory w := by
  exact .notRelayed hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipientIsGov := some false
    sameAssetRelayed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C80Nu289
