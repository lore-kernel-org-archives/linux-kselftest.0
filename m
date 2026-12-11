Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013386;
	b=CsYVyUuToDkI/c+5TS3abTyO/mBvaWl+CuohWEGqsE4ms/YT5s3Fgiu2b+M1KoDsKHrG
	 I4A5zgEcJaJC7b5EjKGCC9AybKP2DkqbwnfS4Hvv+nUheuOwp3Vg+FFW0EWcGSFXzSx29
	 J5AgKDj/X30nPkhxLpmLxFdrT15vNGPrJgqd3MtFsfjb0lzfmq7yj1n5x059rKdr6gvV8
	 mxT5M2qRP2pM8KVntWkPYAkTwPQGOUvNqUYAOOLJ74PDmfMo+qqEpAFFMpScxXfd/lvmT
	 CY1ZarQA8pqRqtCCzpezo114Ulq2Xa9Dw3I0MOrpwU8IxDNOtE5FnmBFPl1KlFbhCJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
	b=msLDMjkVaoni+bExJEE4KuCTvBihJFkJoGSMIyfhRzq9G3GSu5E9BPmAS+rBfPq3acvH
	 Y0W/IM6N8pMTEXkQTEaAAPP9bu4OOQmZ7hneZb0oSVJq2jWW+qcCtCwJhaKQHakHo1bfa
	 5qjcSLGc3Tku1Xvrf/DJziogH6jJ6CVTCL0FKw+tjgOU7vVUZIswAnptzmZzmwwXItyX0
	 DEJkAWRWFJd8sBfVmw906lmD4taPPk09kCj/P4JaztFX0neT0RDM7N/m0MC01OtKRi2xi
	 7xghSx8aKei2ELbdCavGSAekZ8vSlIKoDwPlFqD0/z7Til7BxCYUEkImh83YZPRiBmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DBoBIk1P;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4DC606A6B3
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 18:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4DC606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DBoBIk1P
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4b597558c4cso1219203b6e.1
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 10:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013385; x=1797618185; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
        b=DBoBIk1PHIjs2UIaT2iEpLmJ3OGjggmkITJTsoGNi0b7YnZwVZQtx119dOZ6eT/Nfe
         IiT1uk3IYYN4kmBDI/TcblhqQG0ZXDArnp8iQ79w+ijVTN8KuRum3FeYx1fijgy4TVsL
         cRX1jTq9yreRlPYVGpSoSGsdnqxLeutBSdipqkoz1rxb6r1n/etGDMab6gzWMDCeMMwL
         3BAe8BXGQ4BInzCUcDfZLakfJJa8hMO7clc6wY1+v4uIBNjXXUohLG0v27zepZfUKuoz
         CsHzzOTyeMf5HuZzlRP0r5Op/WPpp4PSZp4nQyXgJtne/hE+6up6sxpHCBnliZCWXaHz
         0gUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013385; x=1797618185;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
        b=dzbHOrqWLgnK/grmHOskIqVFaQ1opG1OXP8/XUBrP26FTQuHSVsC6Z29pbr8uIB9Sa
         NCC5xFIxRZ7lPpOlwkqx1ow4OIf1SYPYcWjxipt3mXTo2Tl2g4ExTh6H0S7Qlh6EUs4t
         gu6P/d6Pc4f9YE7FlWNP9KTrTWtlQftu/g7xZfsvMdLQ7YcKtA4a1HwNgOOCiv7easGj
         7bVNMMfDOJxQ+F3pmDUF22lXMw0zEO/95D90aCD2dTZ0LfY7vi0hpi6sgfnZBpu4Az8c
         sdXL2+D5/qux9YmcFFQoz27QJFNodEk7RpN/tJGR4jnzxrvOi4CDtkTw8xXySxkeLyo0
         ekhg==
X-Forwarded-Encrypted: i=1; AL+hErGPdNw9re2nH7+vP0cm5Bkk2opVCYMKsJ27yPujWKEHbfY6s1GZoNiF1K87Zdw/8jwZb065BbBFSrIi0CHRzsY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cC3YOMefMSVBQB+S5sChbKKUQu2RVw4kf8wAVNGFBa6iPqeI8
	eD7e6kFKoeNHY6GBu6Sc2ZY4Ad/jCwA6LMmHWtoMMp5gc3BkBR0TfmXcFFICVUM+GnM7vRiwh4/
	gWpEpCoXCCBSAa+g7eFj1XjgtWw==
X-Received: from ioof4.prod.google.com ([2002:a5d:8264:0:b0:9ce:2f72:b1ea])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:14d1:b0:4ef:2584:78a3 with SMTP id 5614622812f47-57fc62a02e0mr4642653b6e.52.1797013384459;
 Fri, 11 Dec 2026 10:23:04 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:26 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-20-coltonlewis@google.com>
Subject: [PATCH v11 19/31] KVM: arm64: Allow kvm_vcpu_pmu_resync_el0() to
 resync filters in process context
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Previously, kvm_vcpu_pmu_resync_el0() only scheduled
KVM_REQ_RESYNC_PMU_EL0 when called from interrupt context (such as an
IPI reprogramming host perf events). When perf_pmu_resched_update() is
invoked synchronously from process context during vCPU load/put to
reschedule host events around guest-reserved counters,
armv8pmu_enable_event() calls kvm_set_pmu_events() and
kvm_vcpu_pmu_resync_el0() in process context.

Update kvm_vcpu_pmu_resync_el0() to call kvm_vcpu_pmu_restore_guest()
directly when not in interrupt context so that newly rescheduled host
perf events have their EL0 exclusion filters applied immediately.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/pmu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index 8d8cfc71408db..4967e67b63989 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -213,14 +213,17 @@ void kvm_vcpu_pmu_resync_el0(void)
 {
 	struct kvm_vcpu *vcpu;
 
-	if (!has_vhe() || !in_interrupt())
+	if (!has_vhe())
 		return;
 
 	vcpu = kvm_get_running_vcpu();
 	if (!vcpu)
 		return;
 
-	kvm_make_request(KVM_REQ_RESYNC_PMU_EL0, vcpu);
+	if (in_interrupt())
+		kvm_make_request(KVM_REQ_RESYNC_PMU_EL0, vcpu);
+	else
+		kvm_vcpu_pmu_restore_guest(vcpu);
 }
 
 void kvm_host_pmu_init(struct arm_pmu *pmu)
-- 
2.56.1.987.g2ec0ab4260-goog

