import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2017-02-09 선고 2014두43264 (공무원재직기간합산불승인처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2017-02-09_2014두43264.md` (sha256 `9780c8d5a47280d7…`).
원심: 서울고등법원 2014-09-30 선고 2014누48711, precedent-kr `일반행정/하급심/서울고등법원_2014-09-30_2014누48711.md` (sha256 `5734afccc4567f17…`).
제1심: 서울행정법원 2014-04-03 선고 2013구합22598, precedent-kr `일반행정/하급심/서울행정법원_2014-04-03_2013구합22598.md` (sha256 `d39ea8c6fe0a2ee6…`).
문장 대장: `docs/opens65/ledger/2014두43264.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2014Du43264

namespace I1

/-!
## 쟁점 2014두43264-1 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s19] 원문: "재직기간 합산신청을 할 수 있는 사람은 신청 당시 공무원의 자격을 가지고 있는 재직 중의 자를 의미한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: apply_in_office
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2014-04-03 선고 2013구합22598 · b12] 원문: "사법연수생으로 재직한 기간을 공무원연금법상 공무원 재직기간에 합산하여 달라는 내용의 신청을 하였다"
  상급심에서 파기·배척되지 않음: 처분의 경위로 다툼 없는 사실이다. 원심이 제1심 이유를 그대로 인용했고(a11) 상고심에서 다투어지지 않았다. -/
  f1 : w.service = some .prior
  /-- [제1심 서울행정법원 2014-04-03 선고 2013구합22598 · b50] 원문: "공무원으로 재직 중이 아닌 나머지 원고들에게 재직기간 합산을 거부하는 것"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 그대로 인용했다(a11). 원고들이 퇴직한 뒤 신청했다는 사실은 다투지 않았고, 퇴직자도 신청할 수 있는지만 다투었다. 대법원도 퇴직 후의 신청임을 전제로 판단했다(s18). -/
  f2 : w.inOfficeAtApplication = some false
  /-- [제1심 서울행정법원 2014-04-03 선고 2013구합22598 · b45] 원문: "나머지 원고들은 2010. 12. 31.까지 재직기간 합산신청을 하지 아니하였으므로"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 그대로 인용했고(a11) 상고심에서 다투어지지 않았다. -/
  f3 : ∀ a, w.appliedOn = some a → 20101231 < a

theorem holding (w : World) (hf : Findings w) : ¬ Counted w := by
  intro h
  simp only [Counted, hf.f1, PriorCounted, ProperlyApplied, hf.f2] at h
  rcases h.1.2 with ⟨h, _⟩ | ⟨_, a, ha, _, h⟩
  · cases h
  · exact absurd (Nat.lt_of_lt_of_le (hf.f3 a ha) h) (Nat.lt_irrefl _)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .prior
    inOfficeAtApplication := some false }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, ?_⟩
  intro a h
  simp [model, World.base] at h

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2014Du43264
