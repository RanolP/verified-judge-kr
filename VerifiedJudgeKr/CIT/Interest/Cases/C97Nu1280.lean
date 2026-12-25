import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1998-02-13 선고 97누1280 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-02-13_97누1280.md` (sha256 `5937107d6fa20eb5…`).
문장 대장: `docs/cit28/ledger/97누1280.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C97Nu1280

namespace I1

/-!
## 쟁점 97누1280-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s15] 원문: "원심의 위와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1988. 2. 12. 및 같은 해 3. 2.에 취득한 토지" -/
  f1 : w.acquired = some 19880302
  /-- [s11] 원문: "취득 후 2년 이내에 주택신축공사에 착공하지 아니하였음" -/
  f2 : w.graceMonths = some 24
  /-- [s11] 원문: "1990사업연도와 1991사업연도의 차입금 지급이자" -/
  f3 : w.fiscalYear = some 1991
  /-- [s10] 원문: "주택건축분양업자인 원고가 주택을 건축하여 공급할 목적으로" -/
  f4 : w.ground = .unused
  /-- [s12] 원문: "1986. 9. 11. 시흥군수는" -/
  f5 : w.restrictedFrom = some 19860911

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "당국으로부터 주택건설사업승인을 받지 못하여 주택건축을 하지 못하다가" -/
  a1 : ¬ w.directlyUsed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RealtyBody w ∧ ¬ Restricted w ∧ ¬ JustifiedExcuse w := by
  refine ⟨?_, ?_, ?_⟩
  · simp only [RealtyBody, hf.f4]
    exact ⟨ha.a1, Or.inr ⟨19880302, 24, 1991, Or.inl hf.f1, hf.f2, hf.f3, by decide⟩⟩
  · rintro ⟨_, _, a, f, _, h1, h2, _, h4, _⟩
    rw [hf.f1, Option.some.injEq] at h1
    rw [hf.f5, Option.some.injEq] at h2
    subst h1 h2
    exact absurd h4 (by decide)
  · rintro ⟨_, _, y, hy, h⟩
    rw [hf.f3, Option.some.injEq] at hy
    omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 19880302
    graceMonths := some 24
    fiscalYear := some 1991
    ground := .unused
    directlyUsed := False
    restrictedFrom := some 19860911 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C97Nu1280
