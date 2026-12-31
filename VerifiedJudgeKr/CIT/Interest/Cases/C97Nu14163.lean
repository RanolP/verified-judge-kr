import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1999-04-09 선고 97누14163 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-04-09_97누14163.md` (sha256 `94856dc9c9c895da…`).
문장 대장: `docs/cit28/ledger/97누14163.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C97Nu14163

namespace I1

/-!
## 쟁점 97누14163-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s13] 원문: "이와 결론을 같이 한 원심 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1992. 12. 29." -/
  f1 : w.acquired = some 19921229
  /-- [s9] 원문: "이 사건 부동산(토지 및 그 지상 건물)" -/
  f2 : w.graceMonths = some 6
  /-- [s9] 원문: "원고 법인의 업무에 직접 사용하지 아니하다가" -/
  f3 : w.ground = .unused
  /-- [s9] 원문: "근저당권을 실행하여 이를 취득한 후" -/
  f4 : w.foreclosedByFinancial = true
  /-- [s9] 원문: "1994. 3. 9. 성업공사에 그 매각을 위임" -/
  f5 : w.saleEntrusted = some 19940309
  /-- [s12] 원문: "1993. 12. 30.부터 1994. 3. 8.까지의 69일간" -/
  f6 : w.spanFrom = some 19931230
  /-- [s12] 원문: "1993. 12. 30.부터 1994. 3. 8.까지의 69일간" -/
  f7 : w.spanTo = some 19940308

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고 법인의 업무에 직접 사용하지 아니하다가" -/
  a1 : ¬ w.directlyUsed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NonBusinessSpan w := by
  refine ⟨19931230, 19940308, hf.f6, hf.f7, by decide, ?_⟩
  intro d h1 h2
  have g1 : addMonths 19921229 6 = 19930629 := by decide
  have g2 : addMonths 19921229 12 = 19931229 := by decide
  refine ⟨hf.f3, ha.a1, ⟨19921229, 6, hf.f1, hf.f2, ?_⟩, ?_⟩
  · rw [g1]; exact Nat.lt_of_lt_of_le (by decide) h1
  · rintro ⟨_, ⟨a, ha', hd⟩ | ⟨t, ht, hd⟩⟩
    · rw [hf.f1] at ha'
      cases ha'
      rw [g2] at hd
      exact absurd (Nat.le_trans h1 hd) (by decide)
    · rw [hf.f5] at ht
      cases ht
      exact absurd (Nat.le_trans hd h2) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 19921229
    graceMonths := some 6
    ground := .unused
    foreclosedByFinancial := true
    saleEntrusted := some 19940309
    spanFrom := some 19931230
    spanTo := some 19940308
    directlyUsed := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C97Nu14163
