import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2002-08-27 선고 2001다79457 (임금)

원문: precedent-kr `민사/대법원/대법원_2002-08-27_2001다79457.md` (sha256 `6e04d0642c9a5788…`).
문장 대장: `docs/cba32/ledger/2001다79457.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2001Da79457

namespace I1

/-!
## 쟁점 2001다79457-1 — 보정용

법원의 결론: 단체협약의 방식과 체결권한 요건을 갖췄다
[s18] 원문: "이 사건 1997. 7. 29. 자 약정은 그 내용에 비추어 임금의 감급에 관한 단체협약에 해당하므로"

**미증명** (no_facts): 인정사실(s13)은 노사공동결의서에 위원장과 대표이사의 "직인을 날인받아" 완성했다고만 하고 이름을 적었다(기명)는 구절이 없다. 기명날인이면 규칙(SignOk)이 서지만 날인만이면 2007. 7. 1. 전 협약에서는 규칙이 어느 쪽으로도 정하지 않는다. "기명날인을 하였다고 하더라도"(s16)는 일반 법리 문장이라 사실의 출처로 쓰지 않았다. 서면 작성과 양쪽 서명자의 권한은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "1997. 7. 29. 노사공동결의서를 작성한 후" -/
  f1 : w.concludedOn = some 19970729
  /-- [s13] 원문: "노사공동결의서를 완성한 사실" -/
  f2 : w.written = some true
  /-- [s13] 원문: "소외 노조 사무실에서 위원장의 직인을 날인받고" -/
  f3 : w.unionSign = some .nameSeal ∨ w.unionSign = some .sealOnly
  /-- [s13] 원문: "소외 회사 대표이사의 직인을 날인받아" -/
  f4 : w.employerSign = some .nameSeal ∨ w.employerSign = some .sealOnly
  /-- [s13] 원문: "소외 노조 사무실에서 위원장의 직인을 날인받고" -/
  f5 : w.unionSigner = some .representative
  /-- [s13] 원문: "소외 회사 대표이사의 직인을 날인받아" -/
  f6 : w.employerSigner = some .representative

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.written = some true ∧ (∃ s, w.unionSigner = some s ∧ SignerOk s) ∧ (∃ s, w.employerSigner = some s ∧ SignerOk s) := by
  exact ⟨hf.f2, ⟨_, hf.f5, Or.inl rfl⟩, ⟨_, hf.f6, Or.inl rfl⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    concludedOn := some 19970729
    written := some true
    unionSign := some .nameSeal
    employerSign := some .nameSeal
    unionSigner := some .representative
    employerSigner := some .representative }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2001Da79457
