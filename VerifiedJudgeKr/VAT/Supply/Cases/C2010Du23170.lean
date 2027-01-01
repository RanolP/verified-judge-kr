import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2012-05-09 선고 2010두23170 (부가가치세 환급신청거부 처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-05-09_2010두23170.md` (sha256 `f28d11914e613533…`).
문장 대장: `docs/vat6/ledger/2010두23170.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2010Du23170

namespace I1

/-!
## 쟁점 2010두23170-1 — 보정용

법원의 결론: 재화의 공급이 아니다
[s31] 원문: "본점으로 반출하는 것이 재화의 공급에 해당하지 않는다는 사정만으로"

이 판결이 스스로 세운 법리로 증명함: inter_site_not_supply
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "그 설치공사 등의 시공에 사용하기 위하여 본점으로 반출하는 것" -/
  f1 : w.use = some .otherSiteMaterial
  /-- [s17] 원문: "원고가 수원지점에서 제조한 방화문 등을 그 설치공사 등의 시공에 사용하기 위하여 본점으로 반출하는 것" -/
  f2 : w.cause = some .interSite

theorem holding (w : World) (hf : Findings w) : ¬ Supplied w ∧ ¬ SelfSupply w := by
  refine ⟨not_supplied_of_cause hf.f2 id, ?_⟩
  simp [SelfSupply, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    use := some .otherSiteMaterial
    cause := some .interSite }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2010Du23170
