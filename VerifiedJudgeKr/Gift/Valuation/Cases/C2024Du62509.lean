import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2026-06-25 선고 2024두62509 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-06-25_2024두62509.md` (sha256 `e7fef33cba03f781…`).
문장 대장: `docs/inh60/ledger/2024두62509.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2024Du62509

namespace I1

/-!
## 쟁점 2024두62509-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "이러한 원심판단에는 구 상증세법 시행령 제49조 제4항 및 같은 조 제1항에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 대법원은 유사재산의 매매가액에도 시행령 제49조 제1항 단서가 적용될 수 있다는 법리만 밝히고 원심을 파기환송했다. 관련 빌라가 유사재산인지, 평가심의위원회 심의를 거쳤는지, 처분이 적법한지는 판단하지 않았다(판례내용에 그 사실 문장도 없다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2023. 7. 18. 법률 제19563호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s24] 원문: "이 사건 빌라 증여일인 2021. 12. 31." -/
  f2 : w.cause = .gift
  /-- [s24] 원문: "이 사건 빌라 증여일인 2021. 12. 31." -/
  f3 : w.baseDate = 20211231
  /-- [s24] 원문: "관련 빌라 매매계약일인 2020. 5. 6." -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = false ∧ e.date = some 20200506

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ InPeriod w 20200506 ∧ OutWindow w 20200506 := by
  refine ⟨not_inPeriod_of hf.f2 hf.f3 rfl, Or.inr ?_⟩
  rw [hf.f2, hf.f3]
  rfl

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20211231
    evidence := [{ kind := .sale, amount := 0, date := some 20200506, own := false }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024두62509-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s27] 원문: "법리를 오해한 나머지 필요한 심리를 다하지 아니하여 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 대법원은 '가격변동의 특별한 사정이 없을 것' 요건이 충족되었는지를 스스로 판단하지 않고, 원심이 지가변동률·기준시가 상승만으로 불충족이라고 단정한 것이 심리미진이라며 파기환송했다. 원심의 불충족 판단(s24)은 파기된 판단이어서 전제로 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2023. 7. 18. 법률 제19563호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s24] 원문: "이 사건 빌라 증여일인 2021. 12. 31." -/
  f2 : w.cause = .gift
  /-- [s24] 원문: "이 사건 빌라 증여일인 2021. 12. 31." -/
  f3 : w.baseDate = 20211231
  /-- [s24] 원문: "관련 빌라 매매계약일인 2020. 5. 6." -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = false ∧ e.date = some 20200506

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20211231
    evidence := [{ kind := .sale, amount := 0, date := some 20200506, own := false }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2024Du62509
