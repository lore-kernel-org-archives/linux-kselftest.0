Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797737538;
	b=srPmyq8rNsn//JWVX5lJAqJjrZRFdPfkyW5yqLKL0ItuHwcqozECydWgugRF5HDsAVvi
	 y3+V0vkmou2Ozyl/Oyw4ELrT8RENlqKwwOg3hJrLDY7R5uvsqkZMYCmibV5rvVHB9kEyT
	 OFeOuIHJ04NpMOkvTlqprLU+rYnn5GItBCBLksqZdx6UeAFnR4gLcXDlpxxLHJskBDv2P
	 agC5HNLLUYeLpHLPmmGYnmpeuRT/nkAfGjiunbFem4tPlB5bUJoq1wEP7EUV+7TQV7ppY
	 Sq/S5Hun1Qpt/gMGjQeQVwQyGeCV3KEyppq64+/XTUYYl/BAK6ihQ9a5nGh/DNyljDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FrKozbDV7033ezFAtcVsGzrH0A8ZHjiwyd38J6K05Tc=;
	b=RUXftB82a2GpQRFafc3Bg7tN9bNwV5JvlzzYACraXap6duQn7bYhwz8oCwIBmnKz84el
	 jfq+HW4TITqKyCWBeELcu593iyBn+47NtTiraY4YXsSgrTBQ4rIrBvb1tLyBT8XtFpat9
	 WRy8kECSYkDhLouMxSWpeDkKupFM1lMmRNWJNpjHvUZsi0COajlD/819svZucfVgstXtE
	 mMtSN+xwtnK/QnJHRz+mxgq58KPCgPKFvKpXB1W9QBIwoKpp4lxF5cYGsnrZX8MTxmShx
	 hvMvTYqz4CqKJm3OcXSKDN9IxLkLI+KkS5/E1AiampB//YJncVzR5leFxdrc2UmJNJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbC4tF5z;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B08606A325
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 03:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B08606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbC4tF5z
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so424974a91.1
        for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 19:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797737537; x=1798342337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FrKozbDV7033ezFAtcVsGzrH0A8ZHjiwyd38J6K05Tc=;
        b=MbC4tF5zx2unGASyVaBY+DqJnKqJc3bPO3EzZquiLq6g78HJJ9z1takl3qUGNUvhKz
         z/S2ARfhJRU+CX/825XlqoNiIEdDfA0gJ8WGlgSDYQbZ11qtAX01mUhtG/mpukU9cUxi
         TVzFkx38c9FS2VlQ+RybSKy9eUOngJn0nGpXu3n3KfvQOC2hbc/tCMcMrYlu4p2DpAHX
         Fu6XNGZgarfh48EEXjyErF93kfYS95DaNVP5ZOKClSZ8XvKxwH+JCKmt7/o98DRco3JT
         sn13bLFVELvDY0IXu7rPqgZTzIk8i1pA/j0G6JhwrfKyJDVQsXjHZwk0bBcEfCyNWq3s
         pqug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797737537; x=1798342337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FrKozbDV7033ezFAtcVsGzrH0A8ZHjiwyd38J6K05Tc=;
        b=mrCc+3m3+p5oX5d1KsMz6fVW0IEIe35FQWVARWEJMwScoukdxITzad3WGwv5cEgJ79
         OmCe3mI6VAlvPDe/VgiGuoUebg4nR2yVDto5lZRQlPsYjM69ZhC3bJRmoS/bV+jOIHQt
         cTgjEb5Ji30P3+lbLwSEAwAnTdOZyYp0fy0ROWEhTRnrLZn+Oexs/7sXhSss0wfa51tp
         uui46byrIuEfgYQL+uePJ8K+NgGjFscMZJkkRS7QFAp+6LiMIauPWk0L9zHwoyHimwH0
         LxqxvkZjsdStm0OOoCr0vIQRdpiZ76br2MN0CzWHFcxmRl9isHu2+HTzLa3GPoeSSfBn
         3n1Q==
X-Forwarded-Encrypted: i=1; AL+hErEcgAhKJYr89XG3z5Mzfy3VOhJxnsAGNw3UDmnHQH3rUkaEZ5RWZcLIEtC3hfEuS3U6JU0FuL0cbEYuc9gy8/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF7T49/rroskF4ld7XJtFjjdXQs925tjKDMU9rmK213PI/CLWs
	mhOfWASxPNVJDBMiF0ToLNmnAAmCFv+0SexkGIDJzvVP5qBs9zIv3DBvH/8XBPF2
X-Gm-Gg: AZFdTZcq0M7SKC2p287J1u+YmT0exZFLLJN5YGDewRKef+sVmZgAh+jRzsKCGZAscgH
	JoK4HNBbx/emxoqHbgl9VJR1fVZD8RJ1cR9HUftmkyMZFAsoZLc1cwvc+m18bQIzEe2F+Iwqdud
	/QRPlb0zwgCZT7SOo6UFehgmhyA7jJw9f1dRVPvke6PzY6E2mx3uIqXPHsc9OBJQjRlEVJxDJZV
	jn5HYUgPT9nXS+o0dCIBUeEcdONE61o4Y87HgZaUCorj76FYQF3lDJ949X9AZtktFSo2OF9ysxl
	xH56IHeXOeOdWkq5IwW4dJHoqoO9k6W8ECvYeueYOcLs+08+RHKmjzL7m6PcpqtGw54hkMPMFE2
	4XoIIe1psxJMDzKBiFPn6zJKyi3Vk0L77iOL854ZDpmUYVcsXqQ/6exeOSg4y50wJS2/gEPx/AU
	0bu2Ce0/it97+wN5a4L2MueVsZ+XLCVz3Bzvwqx5Zdj2qnVJEFOZ6DHn4RA0S3FIV3bcz7eLrBQ
	/fesBtGfYXTrSYVKhcuVfoVbkNyjq9jNpdpXbqktzNI8WSLH324EblyGv8dWkZ6lvZwWqfIiLYu
	uIc8DIG2eKCZgLSMb4Kz6+JjbZtqADOmfeNYhS+iuOgFH4OPcNYYMc6IIfOL3+VFpGU=
X-Received: by 2002:a17:90a:ec83:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b9b4221ad5mr2741591a91.34.1797737536921;
        Sat, 19 Dec 2026 19:32:16 -0800 (PST)
Received: from fedora ([211.178.18.119])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143cbcsm2447898a12.16.2026.12.19.19.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 19:32:16 -0800 (PST)
From: UYeol Jo <jouyeol8739@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: shuah@kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	UYeol Jo <jouyeol8739@gmail.com>
Subject: [RFC PATCH] KVM: selftests: Test nested VMCALL with hypercall fixup disabled
Date: Sun, 20 Dec 2026 12:30:27 +0900
Message-ID: <20261220033027.246200-1-jouyeol8739@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The existing svm_vmcall_test verifies that executing VMCALL in an
SVM guest results in a nested VMMCALL exit.

Extend the test to cover the case where
KVM_X86_QUIRK_FIX_HYPERCALL_INSN is disabled. Configure L1 to intercept
exit instead of a VMMCALL exit.

Skip the new subtest when running under a hypervisor, as L0 may
rewrite the hypercall instruction independently of the quirk setting
in the KVM under test.

Assisted-by: ChatGPT:GPT-6.2

Signed-off-by: UYeol Jo <jouyeol8739@gmail.com>
---

Testing:
- AMD bare metal (Linux 7.2.11): both subtests passed.
- virtme-ng (kvm-x86/next): the enabled subtest passed and the
  disabled subtest was skipped.
- Before adding the nested-environment check, both subtests passed
  in virtme-ng with hypercall fixup disabled in L0.

Tracing L0 confirmed that it could rewrite VMCALL into VMMCALL
before the KVM under test handled the instruction.

Feedback is welcome on whether skipping the disabled-quirk
subtest under a hypervisor is appropriate, or whether a more
targeted approach is preferred.

The full selftest and KVM-unit-tests suites have not been rerun
with the final patch.

 .../selftests/kvm/x86/svm_vmcall_test.c       | 46 +++++++++++++++++--
 1 file changed, 41 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/kvm/x86/svm_vmcall_test.c b/tools/testing/selftests/kvm/x86/svm_vmcall_test.c
index 7c57fb7e6422..fc0a6af677dc 100644
--- a/tools/testing/selftests/kvm/x86/svm_vmcall_test.c
+++ b/tools/testing/selftests/kvm/x86/svm_vmcall_test.c
@@ -17,31 +17,44 @@ static void l2_guest_code(struct svm_test_data *svm)
 	__asm__ __volatile__("vmcall");
 }
 
-static void l1_guest_code(struct svm_test_data *svm)
+static void l1_guest_code(struct svm_test_data *svm, bool disable_quirk)
 {
 	struct vmcb *vmcb = svm->vmcb;
 
 	/* Prepare for L2 execution. */
 	generic_svm_setup(svm, l2_guest_code);
 
+	if (disable_quirk)
+		vmcb->control.intercept_exceptions |= 1U << UD_VECTOR;
+
 	run_guest(vmcb, svm->vmcb_gpa);
 
-	GUEST_ASSERT(vmcb->control.exit_code == SVM_EXIT_VMMCALL);
+	if (disable_quirk)
+		GUEST_ASSERT_EQ(vmcb->control.exit_code,
+				SVM_EXIT_EXCP_BASE + UD_VECTOR);
+	else
+		GUEST_ASSERT_EQ(vmcb->control.exit_code, SVM_EXIT_VMMCALL);
+
 	GUEST_DONE();
 }
 
-int main(int argc, char *argv[])
+static void test_vmcall(bool disable_quirk)
 {
 	struct kvm_vcpu *vcpu;
 	gva_t svm_gva;
 	struct kvm_vm *vm;
 
-	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_SVM));
+	pr_info("Testing nested VMCALL with hypercall fixup %s\n",
+		disable_quirk ? "disabled" : "enabled");
 
 	vm = vm_create_with_one_vcpu(&vcpu, l1_guest_code);
 
+	if (disable_quirk)
+		vm_enable_cap(vm, KVM_CAP_DISABLE_QUIRKS2,
+			      KVM_X86_QUIRK_FIX_HYPERCALL_INSN);
+
 	vcpu_alloc_svm(vm, &svm_gva);
-	vcpu_args_set(vcpu, 1, svm_gva);
+	vcpu_args_set(vcpu, 2, svm_gva, (u64)disable_quirk);
 
 	for (;;) {
 		struct ucall uc;
@@ -63,5 +76,28 @@ int main(int argc, char *argv[])
 	}
 done:
 	kvm_vm_free(vm);
+}
+
+int main(int argc, char *argv[])
+{
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_SVM));
+
+	test_vmcall(false);
+
+	/*
+	 * When running nested, L0 may patch VMCALL into VMMCALL
+	 * regardless of the quirk setting in the KVM under test.
+	 */
+	if (this_cpu_has(X86_FEATURE_HYPERVISOR)) {
+		pr_info("Skipping disabled quirk test when running nested\n");
+		return 0;
+	}
+
+	if (kvm_check_cap(KVM_CAP_DISABLE_QUIRKS2) &
+	    KVM_X86_QUIRK_FIX_HYPERCALL_INSN)
+		test_vmcall(true);
+	else
+		pr_info("Skipping hypercall fixup disablement test\n");
+
 	return 0;
 }

base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.56.1

