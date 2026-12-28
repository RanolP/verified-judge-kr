import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 서울고등법원 1990-11-28 선고 89구13914 (퇴직급여심사청구기각결정취소)

원문: precedent-kr `일반행정/하급심/서울고등법원_1990-11-28_89구13914.md` (sha256 `09e76ff1bc97cc68…`).
문장 대장: `docs/opens65/ledger/89구13914.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C89Gu13914

namespace I1

/-!
## 쟁점 89구13914-1 — 검증용(사후 검증)

법원의 결론: 재직기간에 합산·산입되지 않는다
[s36] 원문: "원고가 지원에 의하지 아니하고 임용된 하사관으로 복무하였음을 전제로 한 원고의 이 사건 청구는 이유없으므로"

**미증명** (no_facts): 원고가 재직 중에 합산신청을 하지 않았다는 사실을 법원이 인정한 구절이 없다. 그 내용은 피고의 처분사유로만 나온다(s9). neverApplied나 inOfficeAtApplication을 전제로 둘 수 없어 결론 전체는 끌어내지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "1967.8.8. 파월근무를 위해 장기복무를 지원함으로써 하사관후보로 임명된 후, 같은 해 9.18. 파병되고 이어서 같은 해 12.1. 장기복무하사로 임용되어 복무하다가" -/
  f1 : w.service = some .prior
  /-- [s35] 원문: "위 1967.12.1.부터 1969.2.15.까지는" -/
  f2 : w.periodFrom = some 19671201
  /-- [s35] 원문: "1967.12.1.부터 1969.2.15.까지는" -/
  f3 : w.periodTo = some 19690215
  /-- [s8] 원문: "1989.4.11. 의원면직되면서" -/
  f4 : w.exit = some (.actual 19890411)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Counted w → w.neverApplied = some false ∧ w.inOfficeAtApplication = some true := by
  intro h
  simp only [Counted, hf.f1] at h
  exact ⟨h.1.1, h.1.2.1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .prior
    periodFrom := some 19671201
    periodTo := some 19690215
    exit := some (.actual 19890411) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C89Gu13914
