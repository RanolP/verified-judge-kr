import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1983-08-23 선고 83다카450 (전부금)

원문: precedent-kr `민사/대법원/대법원_1983-08-23_83다카450.md` (sha256 `c67031144cd29dc4…`).
문장 대장: `docs/seiz246/ledger/83다카450.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C83DaKa450

namespace I1

/-!
## 쟁점 83다카450-1 — 검증용(사후 검증)

법원의 결론: 압류가 경합되어 전부명령이 무효다
[s13] 원문: "압류가 경합된 상태에서 발부된 원고의 본건 전부명령은 효력이 없다"

**미증명** (rule_gap): 순환: 다툰 점은 김용백의 압류가 추심금 청구 감축으로 일부 실효되었는가다. 압류의 효력이 이어진다는 것(lapse = none)을 전제로 받으면 다툰 결론을 그대로 받는 것이 된다. 청구 감축은 소의 일부취하일 뿐 추심권의 포기가 아니고, 포기에는 법원에 대한 신고와 등본 송달이 필요하다는 이 판결의 법리(s11·s12)는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이어 1981.9.29 채권전부명령을 득하였고 한편 소외 김용백은 위 회사에 대하여 금 5,180,000원의 약속어음금채권의 집행으로 1979.12.12 위 소외 회사의 피고에 대한 위 공사금채권에 대한 압류 및 전부명령을 받아" -/
  f1 : w.rivals.map (fun r => (r.kind, r.whole, r.timing)) = [(.attachment, some true, some .before)]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.priority = none
  /-- [s8] 원문: "1981.9.29 채권전부명령을 득하였고" -/
  f3 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (∀ r, r ∈ w.rivals → r.lapse = none) → OverlapVoid w := by
  intro hl
  have hm : ((RivalKind.attachment, some true, some Timing.before) : RivalKind × Option Bool × Option Timing) ∈
      w.rivals.map (fun r => (r.kind, r.whole, r.timing)) := by rw [hf.f1]; exact List.mem_cons_self _ _
  obtain ⟨r, hr, he⟩ := List.mem_map.mp hm
  simp only [Prod.mk.injEq] at he
  obtain ⟨_, hw, ht⟩ := he
  refine ⟨hf.f3, by simp [hf.f2], Or.inl ⟨r, hr, ?_, Or.inl hw⟩⟩
  simp [Rival.live, Rival.arrived, Rival.lapsed, ht, hl r hr]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    rivals := [{ kind := .attachment, whole := some true, timing := some .before }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C83DaKa450
