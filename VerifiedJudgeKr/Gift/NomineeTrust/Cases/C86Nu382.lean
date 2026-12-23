import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1987-02-10 선고 86누382 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-02-10_86누382.md` (sha256 `697afafc2a9e1234…`).
문장 대장: `docs/gift45/ledger/86누382.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C86Nu382

namespace I2

/-!
## 쟁점 86누382-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "경험칙에 위배된 증거취사로 사실을 그릇 인정한 것이라는 비난을 면할 수 없고"

**미증명** (court_undetermined): 대법원은 합의·의사연락 없이 일방적으로 한 등기에는 적용할 수 없다는 원심의 법리는 수긍하면서(s14), 원고들 명의 등기가 원고들의 의사에 반하여 경료되었다는 원심의 사실인정을 경험칙 위배로 파기환송했다(s17). 일방적 등기라는 인정(consent = some false)은 파기되었고, 합의가 있었다는 인정도 대법원이 스스로 하지 않았다(명의를 빌려주었다고 자인했다는 서증이 있다고 했을 뿐이다). 증여의제 성립 여부의 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "상속세법 제32조의2 제1항(1981.12.31 법률 제3474호로 개정된 것, 위 탑동에 있는 부동산 이외의 그 나머지 것)" -/
  f1 : w.lawAs = some 3474
  /-- [s15] 원문: "이 사건 토지에 관한 원고들 앞으로의 소유권이전등기" -/
  f2 : w.asset = .land
  /-- [s15] 원문: "이 사건 토지에 관한 원고들 앞으로의 소유권이전등기" -/
  f3 : w.record = .landRegistry
  /-- [s7] 원문: "1983.7.22자로, 수원시 (주소 4 생략) 답 1,978평방미터와 (주소 5 생략) 답 754평방미터에 관하여 1983.9.10자로, (주소 6 생략) 답 1,893평방미터와 (주소 7 생략) 답 2,724평방미터에 관하여 1983.8.29자로, (주소 8 생략) 답 1,384평방미터에 관하여 1983.9.22자로, 각 원고 1 앞으로의 소유권이전등기가 마쳐지고, 수원시 (주소 9 생략) 답 2,993평방미터와 (주소 10 생략) 답 660평방미터 및 (주소 11 생략) 답 1,571평방미터에 관하여 1983.9.12자로, (주소 12 생략) 답 795평방미터와 (주소 13 생략) 답 1,303평방미터에 관하여 1983.8.29자로 각 원고 2 앞으로 소유권이전등기가 마쳐진" -/
  f4 : ∃ d, w.regDate = some d ∧ 19830722 ≤ d ∧ d ≤ 19830922
  /-- [s7] 원문: "그 등기명의를 1984.11.8자로 소외 1 앞으로 환원시킨 사실" -/
  f5 : w.returnKind = .assetToTrustor
  /-- [s7] 원문: "그 등기명의를 1984.11.8자로 소외 1 앞으로 환원시킨 사실" -/
  f6 : w.returnDate = some 19841108
  /-- [s7] 원문: "이 사건 과세처분이 있은 후인 1984.10.17자 및 1984.10.18자로 원고들과의 제소전화해를 하여 그 등기명의를 1984.11.8자로 소외 1 앞으로 환원시킨" -/
  f7 : w.assessedBeforeReturn = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "실질소유자인 소외 1과 등기명의인인 원고들" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Recorded w ∧ w.ownerDiffers := by
  refine ⟨?_, ha.a1⟩
  simp [Recorded, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawAs := some 3474
    asset := .land
    record := .landRegistry
    regDate := some 19830722
    returnKind := .assetToTrustor
    returnDate := some 19841108
    assessedBeforeReturn := true
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, ⟨19830722, rfl, by decide, by decide⟩, rfl, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C86Nu382
