import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2009-01-30 선고 2008다65617 (건물명도)

원문: precedent-kr `민사/대법원/대법원_2009-01-30_2008다65617.md` (sha256 `839524859479a816…`).
문장 대장: `docs/lease3/ledger/2008다65617.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2008Da65617

namespace I1

/-!
## 쟁점 2008다65617-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s30] 원문: "이 사건 분양계약의 해제에도 불구하고 자신의 임차권을 들어 원고의 명도청구에 대항할 수 있다 할 것이다"

**미증명** (rule_gap): 상대방인 원고는 임차주택의 매도인(분양자, 소유자)이고, 쟁점은 임차인이 민법 제548조 제1항 단서의 제3자로서 매매(분양)계약 해제에도 불구하고 매도인의 명도청구에 대항할 수 있는지다. 규칙의 OppRequisites는 상대방의 권리 취득일(refDate)과 견주는 꼴이어서 계약을 해제한 매도인에 대한 대항을 담지 못하고, Rival에도 매도인이 없다. 본문 요건 가운데 법 적용 대상인 임대차, 대항요건 구비, 임대권한 없는 임대인이 아님은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "소외 2는 2005. 8. 27.경 피고와 사이에 이 사건 아파트에 관하여 임대차기간을 2005. 9. 29.부터 2007. 9. 29.까지로 하여 임대차계약을 체결하였는바" -/
  f1 : w.leased = true
  /-- [s11] 원문: "송천마을뜨란채 주공아파트" -/
  f2 : w.premises = .dwelling
  /-- [s21] 원문: "소외 2로부터 이 사건 아파트를 인도받아 거주해 오면서 2005. 10. 19. 전입신고를 한 사실" -/
  f3 : ∃ x : Nat, w.delivered = some x ∧ x ≤ 20051019
  /-- [s21] 원문: "2005. 10. 19. 전입신고를 한 사실" -/
  f4 : w.registered = some 20051019
  /-- [s21] 원문: "원고는 2005. 6. 2. 이 사건 아파트에 관하여 그 명의로 소유권보존등기를 마친 바 있고" -/
  f5 : w.lessor = .nonOwner
  /-- [s11] 원문: "포천시 소흘읍 송우리 725-6" -/
  f6 : w.site = some .gyeonggi

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "원고로부터 그 임대권한을 묵시적으로 부여받았다고 봄이 상당하다" -/
  a1 : w.lessorAuthorized

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LeaseCovered w ∧ Perfected w ∧ ¬ NoTitle w := by
  obtain ⟨x, hx, hle⟩ := hf.f3
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, ⟨20051019, x, 20051019, hx, hf.f4, hle, Nat.le_refl _⟩, fun h => h.2 ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivered := some 20050929
    registered := some 20051019
    lessor := .nonOwner
    site := some .gyeonggi }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2008Da65617
