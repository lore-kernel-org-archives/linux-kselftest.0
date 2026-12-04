Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381361;
	b=Gw95u7GSjwGHZYEjaRp4lqRFCiLdDFzo1bp2o5ju9plWh8o3MPO8olRdPOeHV6RtiCnB
	 2CgF38RlFovS/eRiV7W6tJhfQmkD9eF4/9s9RgpTlKrf1ik2oUabuP/dRuyY5OTb5vxDn
	 LXQ6ZT17uwPsQbQB1KSdcBcWl5LXuKMLycs9imRGN649mdGCri0/AlP+877QgrCKTQFBS
	 PDLHmIY/zCTanqW5B3rt73/zWdglQyXMZfa5RZkumzasJVLQkkq3BJK1ncVXDL9f5tjcg
	 +T4BAyosj9Z8jci+s5prrnJZmkLbzAd7ZOfrmYo4/HBiyjeqdW8wZvu4drvCrfcJ+/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381361;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ko8lvx9iBpSZmP0j38SKozzd9w2AQptPse2OS8afBgI=;
	b=zW45wLXZavnMz7L8y60pAS902VEVOblNqd+5e7H3InrjwW5eZGrLoThVzeT08ZTq8zJz
	 HENtIxgXR6zBRAgNBtUVNNQZWG9ooE9EFIKj8DueQ/hWSximLD4yI+6lqz6vw1wLuon/d
	 9rXnA4X2LeO52yOVVzVjX5XZCP2KCDJdbExzvlS3ykHw9oy5wvclrAIkykofLtfV32PUo
	 y72MB8tdhB+cQvjlKzx62RPzhLVCFHfPfwFH0se9oFr2SoicLqsECnBZijIZM6Fess292
	 HVQi+oqX9pHpOJVC2/RLey2clcM+APKEn9+XeZ0ESAmxviIzw+8RVEVD6cUOp445XbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cy3BPXE6;
	arc=none smtp.remote-ip=95.215.58.73
Received: from mta1.migadu.com (out-73.mta1.migadu.com [95.215.58.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B389606A338
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 10:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B389606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cy3BPXE6
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0r71yIMFELZ+bjucGw5kCmqL/DV7rnqeuA+oN1g9JRg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796381359; v=1; x=1796986159;
 b=Cy3BPXE6tDboAmvlTCjZOSiqwaDrbZ94M+B5fo8DRV8oxjXWLaxb5tmdUfNIF1wj30oXv7sP
 O9teuvYCDFlQzWH2OFM+q05gr/7T29ggOH3VIjhswkZebSHwacZJVe012Wdp8n3NKIc1LoJYXIf
 7qb9wtSnSR78eZKcmGR6ne44=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e5479770fc74a4a5;
	Fri, 04 Dec 2026 10:49:19 +0000
X-Mizu-Trace-ID: e5479770fc74a4a5
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	James Clark <james.clark@linaro.org>,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH 1/2] KVM: arm64: Don't copy the PMU registers between the host and hyp vCPU
Date: Fri,  4 Dec 2026 10:49:10 +0000
Message-ID: <20261204104911.2797512-2-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204104911.2797512-1-fuad.tabba@linux.dev>
References: <20261204104911.2797512-1-fuad.tabba@linux.dev>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The host emulates the PMU of a non-protected guest in pKVM, and EL2
doesn't access the guest's PMU registers in the hyp vCPU. Lazy state
sync copies them anyway.

Since commit 8ee90ca40b10c ("KVM: arm64: Pass the PMU events to the hyp
vCPU of non-protected guests") the guest's counters count, and the perf
overflow handler sets an overflowing counter's bit in the host's copy of
PMOVSSET_EL0 before the host has synced the guest's state. The next sync
overwrites it with the hyp vCPU's stale copy, so the guest takes no
overflow interrupt, or takes it with the overflow bit clear.

Leave the PMU registers out of the copy, like we do for the timer
registers.

Fixes: 734dc8c01c838 ("KVM: arm64: Implement lazy vCPU state sync for non-protected guests")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 0c023ee0cf42a..2d0401a94246b 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -627,7 +627,7 @@ static void __copy_vcpu_state(const struct kvm_vcpu *from_vcpu,
 	to_vcpu->arch.ctxt.fp_regs	= from_vcpu->arch.ctxt.fp_regs;
 
 	/*
-	 * Copy the sysregs, but don't mess with the timer state which
+	 * Copy the sysregs, but don't mess with the timer and PMU state which
 	 * is directly handled by EL1 and is expected to be preserved.
 	 * enum vcpu_sysreg is sparse: VNCR-mapped registers take values
 	 * derived from their VNCR page offset, so the timer registers do
@@ -640,6 +640,16 @@ static void __copy_vcpu_state(const struct kvm_vcpu *from_vcpu,
 		case CNTV_CTL_EL0:
 		case CNTP_CVAL_EL0:
 		case CNTP_CTL_EL0:
+		case PMCR_EL0:
+		case PMSELR_EL0:
+		case PMEVCNTR0_EL0 ... PMEVCNTR30_EL0:
+		case PMCCNTR_EL0:
+		case PMEVTYPER0_EL0 ... PMEVTYPER30_EL0:
+		case PMCCFILTR_EL0:
+		case PMCNTENSET_EL0:
+		case PMINTENSET_EL1:
+		case PMOVSSET_EL0:
+		case PMUSERENR_EL0:
 			continue;
 		}
 		to_vcpu->arch.ctxt.sys_regs[i] = from_vcpu->arch.ctxt.sys_regs[i];
-- 
2.47.3

