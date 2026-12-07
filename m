Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653959;
	b=kvDarOhwp2EUzGNJDP/MWFadJmRpRRDMWICZZFfZv/vHgkE5eWb9q4lXn0jV8N4QwK84
	 JrM2VcbAOIlh7NXjMMa5upycQECBiMxKNaNWyHg2DR6TwKzyqWE/a1ggQk4y6MoMTgBJY
	 E46SSzjdZCwpdFEZWVLryiHNYCXZ+wCS9DIcXJfIiEleyzCTj2Wix8l3+jT4168Lehqk5
	 hZ40g2LdinZN9Kb3zjTYFMdtx6nSP6h8fUI61u1RZhxYTxT2HT5kibgZc2ldiJPRGGUej
	 bk6dDy/fjHDAVvpvLS2s9xfshoz73y8uoggdpHVcJ9PBxOLs63bSgajpJdIHGCwfZOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=;
	b=oo5yg0yNpuJgu76ANfnyMSHrvKMUYpMuFE/B+oG0TdkGlsuMKeHO8Giu+IzVmk0vXyk5
	 2YXDVR0RsiCPUQ9EBEGhbSaNFVU7S1Z2u4Y68KXJt+Ig2SlCj0ohPFZwfj4uRgY3Ccevs
	 oGNpG3sKC+ZIRVLpLZNTo25kt9szXsKBqzs7xQwJNX7IUIFFkHhYjm+zCboFPCpgRzYYc
	 yXn8eL3JUJj/t+cIFM5iJr9Kn4WufrIEs7uQ2fCCP05pa8kin899ItCuYKOLSHCbMLAXx
	 r+Mx49CfYfE8JiJ2feBa9xYzIHeqxrTSBjCAsn3lSj0FDHDI6FQzLbSsnz3tXpOaU/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsotfQ3y;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F650606A322
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 14:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F650606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsotfQ3y
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso1386835a91.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 06:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653958; x=1797258758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=;
        b=dsotfQ3yV9pur/SgjCN4z5AIcqw2lTgUI+26UrexMD/GLozPO5AvIonFL4jJ93BkAz
         yT+Y3ETn/aa6u/C2oncrLKSs9C0ZGqAd8/SRiEzC1VlplMjo0QoFJNG75TQEHFPAaVRh
         MSuM4z/DGtDLS/vcMJHb7YCrzXHmHQLntARObzhWPf56/M9nFlBOjhw9Vbo7E3P1HpAd
         LWfopO/tbT7se23psfq4dP3nnBfeZWOxAAoNg6eN2InV0AcjtsEdLDJyZMGbgImj0p9h
         61avB6VY06TVNrKKmcVb81meMn7BeFXJbp6pQXfuEm8zNt+1w7iRSA4Ja4cCUiAR/41v
         AMRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653958; x=1797258758;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=;
        b=yyfsgtMYfHDKcn7h0xEASXe+xrj1NfdSz4FRzzh1jGSf1Xa0iDIeISEN/IT6u6NOVo
         3r25Rkdhd0GVPIN1NMEpKF3GfmW9LNdQ0nBc/jnt9bCM8cWRZmRtCCk8j90KAmG7JmXX
         sEUPB6fwevl4nW35vSpaa8492n7kl758q+ouR1MT7rMkLlBcf/YVrg3ENxbKQJHKoGdH
         eP03GZP23SThgPLmulzWHwx+9188slFd85hoBLPDRg1UAQy+hMwsnwmBDtbB10g/Oz2g
         XaniNBDlqvXyYbgCiK8oxUtEEuUcYljnWEPowblVTdDyTVKUM3rV86kRwKLm6//sdBvA
         ECJQ==
X-Forwarded-Encrypted: i=1; AL+hErHCY/MTWJRrPZODFDym9FRAOQoKetxlOaDkC6UwPu4v7VRHn9MpV3ocx7SiOvVPaASYpCkuoQ8YismU92w86Sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz993J9g6ZsOmxatJtNYpTG6zz6P03UaWXnoLiJYKg0hj00+fb
	jLiBdbeB4QXpvScRnJackqfPHr7zb/Dujpjdi3vzz2ddyAFaqH04t9o2EnUxmSBW
X-Gm-Gg: AZFdTZeTiGLT+z+Utg5yhx3q0N8xW2SmUFpRwx5LC0a3YD0TuePKzUlEu4GNrkooBlF
	3AkqCIx4N4Np1xC85zw68WizuSEEf6hG9yYYKHEiFgh7pyQAEHxJCrBnn8EaE3/U+xmc5T5nJ90
	0pCmnS1CUr42dO2H+AF/rEKxGDSKvwyagxvaFFu5e/cjU/j8OX3DV3K8a3yrma3l9IKV0OaM0bL
	fJv78/JWztBVi5GzLRpI1EBc2TfbejOJ8ixrng3J1XUswPt2HeCTo0DBZg1xubJGc5NwQbIkRKW
	6cmZMGhFzPy3EZsmDUTycS+N4CrW5TRQ+YfWqzHKXQ/U5X74dMwl2u69qPU0LBlbL+2ZWGQ8OEr
	1XNEovpE/9vDrqRbw+C9i59hp3MTgOv2hCdjn9wYpSKLX+MmIygscDgCk7lqOPvjP5pn3AjGORO
	TJzIpdEZJyZoEXb0eOLfTaTYgwQke54mWqM24Ke26g/gA/ctUwBEg9VmaIPhNTEx0r5byMyBo2s
	jgme4CbZLyF/lSDCYnbjYZkHhMni92u6yedd0+iCfeEC92lrGNBZOvCyLo+gc8m6M6mxgRX1vJZ
	lhOqxGf9veSohkvetR5L3kt4gyVXQNDDsgazAh44PKtD+N86tHpV
X-Received: by 2002:a17:90b:4d0d:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b5e0536d9bmr9995859a91.5.1796653958427;
        Mon, 07 Dec 2026 06:32:38 -0800 (PST)
Received: from localhost.localdomain ([2001:569:fe33:d600:f41a:cfd7:aa3a:31b8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660944fsm7059360a91.1.2026.12.07.06.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:32:38 -0800 (PST)
From: Kenyan Nagy <kenyan.nagy@gmail.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: arm64: selftests: Verify resumption after a forwarded SMCCC call
Date: Mon,  7 Dec 2026 07:32:10 -0700
Message-Id: <20261207143210.1445-1-kenyan.nagy@gmail.com>
X-Mailer: git-send-email 2.36.1.windows.1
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

From: Kenyan Nagy <kenyan.nagy@msvu.ca>

test_filter_fwd_to_user() checks the hypercall exit and its metadata,
then frees the VM. It does not check that userspace can supply a return
value and resume the guest.

Verify the function ID in x0, write a known return value to x0 and run
the vCPU again. Require a synchronization ucall carrying that value.
Reuse the existing guest code and conduit selection.

Tested the selftest built from v7.4-rc3 on Raspberry Pi 4 (Cortex-A72,
Linux 6.18.60+rpt-rpi-v8), with HVC and SMC at EL1, and on a modeled
KVM host (QEMU 11.1.3 TCG, Linux 7.0.0-44-generic) with HVC and SMC
at EL1 and SMC at vEL2. The modeled guest exception level was verified
using a separate diagnostic build.

A test-only wrong-return mutation (0x12345679 instead of 0x12345678)
failed at the expected assertion on the Pi and in both modeled modes.
A separate SMC-only mutation also failed in both modeled modes.
Restored binaries matched the candidate and passed again. Physical
nested virtualization was not tested.

AI assistance: ChatGPT (GPT-6.2) helped identify the test coverage gap,
draft the change, and prepare the qualification harness and changelog.
The work was prompted by downstream ARM64 KVM bring-up and the request
to extend existing upstream regression coverage. Claude reviewed the
reported physical result and suggested additional mode coverage.

Signed-off-by: Kenyan Nagy <kenyan.nagy@msvu.ca>
---
 tools/testing/selftests/kvm/arm64/smccc_filter.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/smccc_filter.c b/tools/testing/selftests/kvm/arm64/smccc_filter.c
index a41ed3e01..4e1aaec1b 100644
--- a/tools/testing/selftests/kvm/arm64/smccc_filter.c
+++ b/tools/testing/selftests/kvm/arm64/smccc_filter.c
@@ -242,9 +242,11 @@ static void expect_call_fwd_to_user(struct kvm_vcpu *vcpu, u32 func_id,
 /* SMCCC calls forwarded to userspace cause KVM_EXIT_HYPERCALL exits */
 static void test_filter_fwd_to_user(void)
 {
+	const u64 ret = 0x12345678;
 	enum smccc_conduit conduit;
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
+	struct ucall uc;
 
 	for_each_conduit(conduit) {
 		vm = setup_vm(&vcpu);
@@ -255,6 +257,15 @@ static void test_filter_fwd_to_user(void)
 		vcpu_run(vcpu);
 		expect_call_fwd_to_user(vcpu, PSCI_0_2_FN_PSCI_VERSION, conduit);
 
+		TEST_ASSERT_EQ(vcpu_get_reg(vcpu, ARM64_CORE_REG(regs.regs[0])),
+			       PSCI_0_2_FN_PSCI_VERSION);
+		vcpu_set_reg(vcpu, ARM64_CORE_REG(regs.regs[0]), ret);
+		vcpu_run(vcpu);
+		if (get_ucall(vcpu, &uc) != UCALL_SYNC)
+			TEST_FAIL("Unexpected ucall: %lu", uc.cmd);
+
+		TEST_ASSERT_EQ(uc.args[1], ret);
+
 		kvm_vm_free(vm);
 	}
 }

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

