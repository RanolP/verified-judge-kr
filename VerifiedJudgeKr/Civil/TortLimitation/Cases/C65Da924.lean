import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1965-09-07 선고 65다924 (위자료)

원문: precedent-kr `민사/대법원/대법원_1965-09-07_65다924.md` (sha256 `6504c205dd4c2492…`).
문장 대장: `docs/tort766/ledger/65다924.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C65Da924

namespace I1

/-!
## 쟁점 65다924-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s21] 원문: "민법 제766조 제1항의 법리를 오해한 잘못이 있다 아니할 수 없으므로 논지는 이유있고"

**미증명** (no_facts): 판결문에 소 제기일(권리행사일, claimDate)을 말하는 구절이 없다. 대법원은 사고일(1958.2.2.)에 손해 및 가해자를 알았다고 보아야 한다며 시효 항변을 배척한 원심을 파기환송했을 뿐, 소가 언제 제기되었는지 적지 않았다(원고들이 1963.4월경 배상금 이야기를 들었다는 원심 인정만 있다). 그래서 Lapsed w를 끌어낼 수 없다. 피고가 국가(대한민국 외 1인)라는 점은 당사자 표시(절차 문장)에만 있고 피고가 둘이어서 debtor로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고등의 본건 불법행위에 인한 손해배상청구권" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "그날 가해자를 알았다 할 것임에도" -/
  a1 : w.knewOn 19580202

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ c, 19610202 < c → ShortRunOut w c := by
  intro c hc
  exact ⟨hf.f1, 19580202, ha.a1, hc⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19580202 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C65Da924
