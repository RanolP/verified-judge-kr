import VerifiedJudgeKr.CIT52.Statute

/-!
# 판례 법리를 일반 명제로

개별 사건 재현과 별도로, 보정용 판례가 선언한 법리를 모든 사실관계에 대한 theorem으로 적는다.
-/

namespace VJK.CIT52

/-- 조세회피 의도는 부당행위계산 부인의 요건이 아니다.
(판례: 경제적 합리성 유무로 판단하며 조세회피 목적이 있어야만 하는 것은 아니다.) -/
theorem calibrated_ignores_intent (f : Facts) (b : Bool) :
    calibrated { f with avoidanceIntent := b } = calibrated f := rfl

theorem and2_false_left (y : Option Bool) : and2 (some false) y = some false := by
  cases y with
  | none => rfl
  | some b => cases b <;> rfl

theorem and2_false_right (x : Option Bool) : and2 x (some false) = some false := by
  cases x with
  | none => rfl
  | some b => cases b <;> rfl

theorem and2_true {x y : Option Bool} (h : and2 x y = some true) : x = some true ∧ y = some true := by
  cases x with
  | none => cases y with
    | none => exact absurd h (by decide)
    | some b => cases b <;> exact absurd h (by decide)
  | some a => cases a with
    | false => cases y with
      | none => exact absurd h (by decide)
      | some b => cases b <;> exact absurd h (by decide)
    | true => cases y with
      | none => exact absurd h (by decide)
      | some b => cases b with
        | false => exact absurd h (by decide)
        | true => exact ⟨rfl, rfl⟩

/-- 3값 논리곱은 한 항목이라도 `some false`면 `some false`다. -/
theorem and3_false_of_mem : ∀ (xs : List (Option Bool)), some false ∈ xs → and3 xs = some false
  | [], h => by cases h
  | x :: xs, h => by
    cases h with
    | head => exact and2_false_left _
    | tail _ h' =>
      show and2 x (and3 xs) = some false
      rw [and3_false_of_mem xs h']
      exact and2_false_right x

/-- 3값 논리곱이 `some true`면 모든 항목이 `some true`다. -/
theorem and3_true : ∀ (xs : List (Option Bool)), and3 xs = some true → ∀ x ∈ xs, x = some true
  | [], _, x, hx => by cases hx
  | y :: ys, h, x, hx => by
    have ⟨hy, hys⟩ := and2_true h
    cases hx with
    | head => exact hy
    | tail _ hx' => exact and3_true ys hys x hx'

/-- `calibrated`가 부인하면 네 요건이 모두 참이다. -/
theorem calibrated_deny_iff_parts (f : Facts) (h : calibrated f = .deny) :
    f.nonprofitOwnPurpose = false ∧ f.exclusions = [] ∧ relatedCal f = some true ∧
    kindRequirement f = some true ∧
    priceTest f (thresholdInForce f.citation f.actDate f.actBefore) = some true ∧
    f.rationality = .noSpecialCircumstance := by
  unfold calibrated at h
  cases hn : f.nonprofitOwnPurpose <;> simp [hn] at h
  cases he : f.exclusions with
  | cons _ _ => simp [he] at h
  | nil =>
    simp [he] at h
    split at h
    · rename_i hand
      have hall := and3_true _ hand
      refine ⟨rfl, rfl, hall _ (by simp), hall _ (by simp), hall _ (by simp), ?_⟩
      have hr := hall _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _
        (List.mem_cons_self _ _))))
      cases hrat : f.rationality <;> simp [hrat] at hr
      rfl
    · simp at h
    · simp at h

/-- 시가 증명책임은 과세관청에 있다: 시가가 증명되지 않으면 부인하지 않는다.
(2003두5235, 2003두12493, 2006두8648, 2007두17892, 2013두10335, 2014두40517) -/
theorem burden_on_authority (f : Facts) (hp : f.price = .notProven) :
    calibrated f ≠ .deny := by
  intro h
  have ⟨_, _, _, _, hpt, _⟩ := calibrated_deny_iff_parts f h
  unfold priceTest at hpt
  rw [hp] at hpt
  cases f.kind.direction <;> simp at hpt

/-- 경제적 합리성을 인정할 사정이 있으면 부인하지 않는다(97누13184 등). -/
theorem rational_not_denied (f : Facts) (r : String) (hr : f.rationality = .present r) :
    calibrated f ≠ .deny := by
  intro h
  have ⟨_, _, _, _, _, hrat⟩ := calibrated_deny_iff_parts f h
  rw [hr] at hrat
  cases hrat

/-- 특수관계가 없으면 부인하지 않는다(법 제52조 제1항 문언). -/
theorem unrelated_not_denied (f : Facts) (hr : f.relation = .none) :
    calibrated f ≠ .deny := by
  intro h
  have ⟨_, _, hrel, _⟩ := calibrated_deny_iff_parts f h
  simp [relatedCal, hr] at hrel

/-- 상대방 기준으로만 특수관계가 있으면, 쌍방관계 규정(2012. 1. 1. 이후 개시 사업연도) 전에는
부인하지 않는다(2008두150 전원합의체, 2011두1832). -/
theorem one_sided_relation_before_2012 (f : Facts) (hr : f.relation = .counterpartySideOnly)
    (hc : f.citation.decreeBefore = none) (s : Date) (hs : f.fyStart = some s) (hlt : s < 20120101) :
    calibrated f ≠ .deny := by
  intro h
  have ⟨_, _, hrel, _⟩ := calibrated_deny_iff_parts f h
  simp [relatedCal, hr, bidirectionalInForce, decreeFeature, hc, hs] at hrel
  exact absurd hrel (Nat.not_le.mpr hlt)

/-- 비영리법인의 고유목적사업 거래에는 적용하지 않는다(2013두12645). -/
theorem nonprofit_own_purpose (f : Facts) (h : f.nonprofitOwnPurpose = true) :
    calibrated f = .noDeny := by
  simp [calibrated, h]

/-- 회수 지연 인정이자는 채권 보유를 전제로 한다(2007두16561, 2010두4599). -/
theorem delayed_collection_needs_claim (f : Facts) (hk : f.kind = .delayedCollection)
    (hc : f.claimHeld = false) : calibrated f ≠ .deny := by
  intro h
  have ⟨_, _, _, hkr, _⟩ := calibrated_deny_iff_parts f h
  simp [kindRequirement, hk, hc] at hkr

/-- 보정은 요건을 더할 뿐이다: 보정 규칙이 부인하면 문언 규칙도 부인한다.
즉 판례 보정으로 부인 범위가 넓어지지 않았다. -/
theorem calibrated_narrows_literal (f : Facts) (h : calibrated f = .deny) :
    literal f = .deny := by
  have ⟨_, hex, hrel, _, hpt, _⟩ := calibrated_deny_iff_parts f h
  have hnone : f.relation ≠ .none := by
    intro hr; simp [relatedCal, hr] at hrel
  have hnp : f.price ≠ .notProven := by
    intro hp
    unfold priceTest at hpt
    rw [hp] at hpt
    cases f.kind.direction <;> simp at hpt
  unfold literal
  simp only [hnone, if_false, hex, List.isEmpty_nil]
  have : (match f.price with
      | .notProven => { f with price := .deviates none }
      | _ => f) = f := by
    cases hfp : f.price <;> simp_all
  simp [this, hpt]

/-! ## 버전에 따라 결론이 갈리는 예

같은 거래라도 시행령 제88조 제3항(2007. 2. 28. 이후 거래분)이 적용되는지에 따라 결론이 다르다. -/

/-- 시가 100억 원 자산을 99억 원에 양도: 차액 1억 원(1%)으로 3억원·5% 기준 미달. -/
def smallGapSale (act : Date) : Facts :=
  { kind := .underpricedTransfer, actDate := some act,
    price := .amounts 10000000000 9900000000 }

/-- 2007. 2. 27. 거래: 제3항이 아직 없으므로 부인한다. -/
theorem smallGap_before_threshold : calibrated (smallGapSale 20070227) = .deny := by decide

/-- 2007. 2. 28. 거래: 제3항 기준 미달로 부인하지 않는다. -/
theorem smallGap_after_threshold : calibrated (smallGapSale 20070228) = .noDeny := by decide

/-- 같은 거래라도 상장주식을 한국거래소에서 거래했으면 제3항이 적용되지 않는다(제4항). -/
theorem smallGap_listed_exchange :
    calibrated { smallGapSale 20070228 with listedExchange := true } = .deny := by decide

/-- 판례에 "구 시행령(대통령령 제19891호로 개정되기 전의 것)" 표기가 있으면, 거래일이 2007. 2. 28.
이후여도 그 버전에는 제3항이 없다. 명시 표기가 부칙 추정보다 앞선다. -/
theorem explicit_citation_overrides :
    calibrated { smallGapSale 20070301 with citation := { decreeBefore := some 19891 } } = .deny := by
  decide

/-- 거래일을 모르고 제3항 적용 여부가 결론을 가르면 유보한다. -/
theorem unknown_date_undetermined :
    calibrated { smallGapSale 20070301 with actDate := none } = .undetermined := by decide

end VJK.CIT52
