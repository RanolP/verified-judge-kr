import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2001-10-12 선고 2000다19373 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2001-10-12_2000다19373.md` (sha256 `65c665458c412c8d…`).
문장 대장: `docs/seiz246/ledger/2000다19373.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2000Da19373

namespace I1

/-!
## 쟁점 2000다19373-1 — 보정용

법원의 결론: 압류가 경합되어 전부명령이 무효다
[s8] 원문: "원고의 이 사건 전부명령은 압류가 경합된 상태에서 발령된 경우에 해당하여 무효이고"

**미증명** (no_facts): 피압류채권액·각 압류액·전부 압류 여부가 판결문에 없어 압류액의 합이 채권액을 넘는다는 것(또는 어느 한쪽이 채권 전부를 압류했다는 것)을 세울 수 없다. 가압류결정이 전부명령보다 먼저 송달되었다는 날짜도 없고, "28일에는 … 경합상태에 놓여 있었다"는 구절만 있다. 순환: 이 구절에서 선후나 전부 압류를 가져오면 경합이라는 결론을 전제로 받는 것이 된다. 다툰 점인 취하의 효력 시점(전부명령 송달 때 가압류가 아직 효력을 잃지 않았다는 것)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "소외 왕성중기건설 주식회사 및 유한회사 대영판유리상사의 채권가압류 집행의 효력은 채권가압류신청의 취하통지서가 제3채무자인 대한민국에 송달된 1998. 7. 31." -/
  f1 : w.rivals = [{ kind := .provisional, lapse := some (.on 19980731) }, { kind := .provisional, lapse := some (.on 19980731) }]
  /-- [s8] 원문: "원고가 채권자인 채권압류 및 전부명령정본이 제3채무자인 대한민국에 송달된 같은 달 28일" -/
  f2 : w.servedOn = some 19980728
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.rectified = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.priority = none
  /-- [s8] 원문: "원고가 채권자인 채권압류 및 전부명령정본" -/
  f5 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.rivals ≠ [] ∧ ∀ r, r ∈ w.rivals → r.lapsed w = some false := by
  refine ⟨by simp [hf.f1], ?_⟩
  intro r hr
  simp [hf.f1] at hr
  subst hr
  simp [Rival.lapsed, serviceDate, hf.f2, hf.f3, precedes]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    servedOn := some 19980728
    rivals := [{ kind := .provisional, lapse := some (.on 19980731) }, { kind := .provisional, lapse := some (.on 19980731) }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2000Da19373
