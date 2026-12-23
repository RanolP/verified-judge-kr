import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2009-09-24 선고 2009두5404 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-09-24_2009두5404.md` (sha256 `19b6a1613e4a62e7…`).
문장 대장: `docs/gift45/ledger/2009두5404.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2009Du5404

namespace I1

/-!
## 쟁점 2009두5404-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s45] 원문: "원고 정철 주장의 명의신탁관계를 쉽게 배척한 데에는 심리미진 등의 잘못이 있다고 할 것이고"

**미증명** (court_undetermined): 대법원은 실제소유자가 명의자와 다르다는 점의 증명책임이 과세관청에 있다는 법리를 원심이 오해했고, 원고 정철이 당초부터 소외 1 망인에게 명의신탁했다는 주장을 심리 없이 배척했다는 이유로 파기환송했다. 원고 정철이 실제소유자인지(ownerDiffers)는 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 8828
  /-- [s10] 원문: "주주명부상 원고 정철이 그 주주로 등재되어 있는 주식" -/
  f2 : w.asset = .share
  /-- [s10] 원문: "주주명부상 원고 정철이 그 주주로 등재되어 있는 주식" -/
  f3 : w.record = .shareRegister
  /-- [s18] 원문: "2004. 3. 19.부터 2004. 5. 11.까지 사이에 처남인 원고 정철 및" -/
  f4 : ∃ d, w.regDate = some d ∧ 20040319 ≤ d ∧ d ≤ 20040511

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Has w 3474 19820101 ∧ Target w ∧ Recorded w := by
  have _ := hf.f4
  refine ⟨?_, ?_, ?_⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    record := .shareRegister
    regDate := some 20040319 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨20040319, rfl, by decide, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2009Du5404
