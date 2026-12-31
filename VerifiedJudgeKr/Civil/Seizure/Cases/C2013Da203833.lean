import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2015-08-27 선고 2013다203833 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2015-08-27_2013다203833.md` (sha256 `cec4ea4c6dc894f5…`).
문장 대장: `docs/seiz246/ledger/2013다203833.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2013Da203833

namespace I1

/-!
## 쟁점 2013다203833-1 — 보정용

법원의 결론: 체납처분 압류채권자는 집행공탁금의 배당절차에서 배당을 받을 지위에 있다
[s15] 원문: "위 집행공탁에 따른 이 사건 배당절차에서 체납처분에 의한 압류채권자인 피고는 배당을 받을 채권자의 지위에 있다"

이 판결이 스스로 세운 법리로 증명함: tax_seizer_shares
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "신탁재산교부청구권 전부를 대상으로 체납처분에 의한 이 사건 압류를 한" -/
  f1 : w.rivals = [{ kind := .tax, whole := some true }]
  /-- [s15] 원문: "원고의 민사집행법에 따른 압류 및 추심명령" -/
  f2 : w.order = some .collect
  /-- [s15] 원문: "경합한 후에 제3채무자인 ○○○○○○○○ 주식회사가 그 정산금을 민사집행법 제248조 제1항에 따라 집행공탁한 사실" -/
  f3 : w.execDeposited = some true

theorem holding (w : World) (hf : Findings w) : TaxSeizerShares w := by
  exact ⟨hf.f2, hf.f3, _, by rw [hf.f1]; exact List.mem_singleton.mpr rfl, rfl, rfl⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rivals := [{ kind := .tax, whole := some true }]
    order := some .collect
    execDeposited := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2013Da203833
