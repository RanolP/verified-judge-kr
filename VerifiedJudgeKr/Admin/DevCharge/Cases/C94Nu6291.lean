import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1994-07-29 선고 94누6291 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1994-07-29_94누6291.md` (sha256 `845d8f5bbb27bc7c…`).
문장 대장: `docs/devcharge5/ledger/94누6291.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C94Nu6291

namespace I1

/-!
## 쟁점 94누6291-1 — 검증용(사후 검증)

법원의 결론: 처분의 상대방은 납부 의무자가 아니다
[s8] 원문: "이 사건 개발부담금의 납부의무자는 이 사건 사업시행자인 위 조합이고 그 조합원들인 원고들이 아니므로"

**미증명** (no_facts): 조합원이 의무자가 아니라는 결론은 1993. 8. 12. 전의 법률이 적용되거나 조합의 해산·재산 부족이 없을 때 나온다. 판결문은 "구 개발이익환수에관한법률"(m1)이라고만 하고 어느 개정 전의 법률인지, 사업이 언제 끝났는지, 조합이 해산했거나 재산이 부족한지를 말하지 않는다. 조합원이라는 지위만으로는 원칙상 의무자가 되지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 조합원들인 원고들" -/
  f1 : w.position = some .unionMember
  /-- [s8] 원문: "위 조합은 1989.5.20. 피고로부터 이 사건 토지에 관하여 아파트지구개발사업의 사업계획을 승인받아" -/
  f2 : w.permitDate = some 19890520

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ LiableByPosition w := by
  rintro ⟨p, hp, hd⟩
  rw [hf.f1] at hp
  cases hp
  simp [defaultLiable] at hd

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .unionMember
    permitDate := some 19890520 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C94Nu6291
