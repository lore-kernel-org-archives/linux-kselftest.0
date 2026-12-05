Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431155;
	b=rrlyuPeoo8g6GMSASWq18QsYUC8me2LMapztXv/5Dmyu8Tvj0+6oqGxR+PZY8VQiq9qr
	 1GYIvQ6rAm2Eo6PnTgzF35cq50hGQh1f25zzLiTilLV99GDRYGo5Z2BQphOh4kMWI0eCb
	 yOjqD63Aimb90cb3On9tj06rwAulfeEOntJKfAB2mubYJ1femTnG9VCnUF7r2eHofWmet
	 NLr5vFQEnvPL+cU4YZKreKnjj0AYjLz/TMgYyrhDBiYdVTlW1mRh8lspBEXNwnIk0ahYX
	 j1bqWW7sBXOSMNIIM4A80XafawZ9wkyN+lCBYLAMn/v8XbsshGVKvNipqQ8ZjgmCt6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uA8ltNsY2U1SgjdZ8LE4KBCDZXwAUhscYarJrlPOh6c=;
	b=Lw0OI2zEUfaQwRg+szT8j6LaeIyZKU85Ln46QtmPi96h5EMwufLFTRFP2dBYCb9gzl5G
	 cdggiZ4L5T0Pi0Uk5lX900BL/mRDJ5wjalUatVvHFbGbzCQkQ6ppPxCltTxmXv11nCOsn
	 pLQHFbkOo8PjIZofU2gb69XNxfF/TrcLfMFigTnu/4ddWS31snWnqx3iDnMiuvfqYJ7x7
	 aeJFmketHgtAlIodW8WnaHX4YgaOBkNJ3G1oYBDzZoJJCuC4/eCrmJ8M7RFBgw8mXkQgB
	 uUY5bfZFyqnteH1UFHYwNgJn5sCNKdTzmbUmOpY+LNSpZA2nK0rjaP8ovlPNnrIlwcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eAc2WTgt;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF17760A2626
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 00:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF17760A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eAc2WTgt
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so1281160a91.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 16:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431154; x=1797035954; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uA8ltNsY2U1SgjdZ8LE4KBCDZXwAUhscYarJrlPOh6c=;
        b=eAc2WTgt+9JPcKhvsX+7fVNODgSflWDJgbr52Znz7PONU7fLro7e9t4dtPx3qqbwDl
         A43L9qedVxRWPGPe2UTAAtpu5dflHxFkzI9sxkQGjN6bFcDb7utc2P1sKwtqLdEIsYI0
         ADb60E/80u86+Cml5tnem5KvOQUAZ4o8N+93LxMIuqm5l+9H6pADQyAeVJWl1iJQA+LI
         zbaW1p/g5FnwBgkw9U3boSykB73VWNmxKWK7Iga0WEyXVu/2pcbCnx4DRLhe/SFHZktb
         b8qeihPxYA+dTM7zQhWjf9M6UL6C8buBO+QkyHYnO4EeUztnrBqdl98NB4K1Psh1bQT/
         IoMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431154; x=1797035954;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uA8ltNsY2U1SgjdZ8LE4KBCDZXwAUhscYarJrlPOh6c=;
        b=VajFVRO3coklVDpE6S32imJtDcO0CDCbn4J6E+3ijzLy+PGRk0SDOvzQxCj9mljxEY
         wvJbfAl+d/iEka0tjJvZHNnoBvBTbJThGM4xwUO7+PQMkBtuQtYzKSixQj8DbEE/6hWP
         /3fYl/4r0wvzgMnVpLby2uGLjFEiW610rBva4Xf94wpxeaYixvuZCZ1cLnklvmtHvZ5r
         dAR2Vxhm0qgSnDFUgdkjpfzlBdDkhZNxk3diOjrO7zpCR0wHQhvEfRyZBkQ4A5USI42g
         uXZ7pX5k7vn3CLmAfYfGL8DUhwsKJqQ0FoL+l0FXT1BzWH/jeoWAN9IiBwb/7KZVKDB0
         7MOA==
X-Forwarded-Encrypted: i=1; AL+hErEpj7HcNXcyJNCmxMaUlrAMEmDSMXO6Iu4UowZlIGG6laah7aLdgKxRGSoSBlTLX87Qe8iJ8GhGL//EsgspPO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzJX+jcVqjSyw7+NKnOZWbSfzannnEMeHExFGdm9otlOUZ7u5V
	kQ2niuzJVH81fzStlwCqTsQvtoxMir3Cedh0e+5LfAiRxAWsslSB0JSws7C46ZeqXG3xJw+KDmE
	Aec8l+g==
X-Received: from pjbnr5.prod.google.com ([2002:a17:90b:2405:b0:3b5:ec72:8a6c])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:5848:b0:3b3:ab75:c94f
 with SMTP id 98e67ed59e1d1-3b5e060703bmr3100448a91.31.1796431153981; Fri, 04
 Dec 2026 16:39:13 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:41 +0000
In-Reply-To: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
X-Developer-Key: i=wyihan@google.com; a=ed25519; pk=cRi0fKzS5BMxlHyHY2pJv3w/1zcgfYKr6EYGYppdMYc=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=2798;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=8/G1hdJgjt89glbJ6q1Vdy5gVXot6GScGMN5ABOBztM=; b=AETVwILWnFkx0yOIKF1AwzgwnyRfvCAp0WyNcEEBszpEmVMoe1fbu9QMtBCw1g+v9/SSgxddK
 5XJyeHsni7mDqE0lSvO5q76KMa4YL1dnbXXTFSEmnAdUo7T4SJecsGC
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-6-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 6/9] KVM: selftests: TDX: Add TDX MSR reads test
From: Lisa Wang <wyihan@google.com>
To: Ackerley Tng <ackerleytng@google.com>, Binbin Wu <binbin.wu@linux.intel.com>, 
	Chao Gao <chao.gao@intel.com>, Chenyi Qiang <chenyi.qiang@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Ira Weiny <iweiny@kernel.org>, Isaku Yamahata <isaku.yamahata@intel.com>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-kselftest@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
	"Pratik R. Sampat" <pratikrajesh.sampat@amd.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Roger Wang <runanwang@google.com>, 
	Ryan Afranji <afranji@google.com>, Sagi Shahar <sagis@google.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, Xiaoyao Li <xiaoyao.li@intel.com>, 
	Andrew Jones <andrew.jones@linux.dev>
Cc: Jeremiah McReynolds <jmcrey@google.com>, kvm@vger.kernel.org, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, x86@kernel.org, Lisa Wang <wyihan@google.com>
Content-Type: text/plain; charset="utf-8"

From: Sagi Shahar <sagis@google.com>

Following the previous patch that verified TDX MSR writes, add
selftests to verify MSR reads in the TDX environment using the same
MSR filter (allowing reads of MSR_IA32_MISC_ENABLE and denying reads
of MSR_IA32_POWER_CTL).

This selftest verifies KVM's TDX RDMSR handling:
- Allowed read: KVM parses the requested MSR index, fetches the 64-bit
  value from its shadow state, and returns it in the guest's %r11.
- Denied read: KVM blocks MSR reads denied by KVM_X86_SET_MSR_FILTER
  and returns TDVMCALL_STATUS_INVALID_OPERAND to the guest.

Signed-off-by: Sagi Shahar <sagis@google.com>
Co-developed-by: Lisa Wang <wyihan@google.com>
Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h |  6 ++++++
 tools/testing/selftests/kvm/x86/tdx_vm_test.c     | 26 +++++++++++++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
index 1dd18f1411c1..e0916d9bce4b 100644
--- a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
+++ b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
@@ -6,6 +6,7 @@
 
 /* TDX hypercall Leaf IDs */
 #define TDVMCALL_IO				30
+#define TDVMCALL_RDMSR				31
 #define TDVMCALL_WRMSR				32
 #define TDVMCALL_GET_TD_VM_CALL_INFO		0x10000
 #define TDVMCALL_MAP_GPA			0x10001
@@ -39,4 +40,9 @@ static inline u64 tdx_msr_write(u32 index, u64 data)
 	return __tdvmcall(TDVMCALL_WRMSR, index, data, 0, 0, NULL);
 }
 
+static inline u64 tdx_msr_read(u32 index, u64 *data_out)
+{
+	return __tdvmcall(TDVMCALL_RDMSR, index, 0, 0, 0, data_out);
+}
+
 #endif /* SELFTEST_KVM_TDX_TDX_H */
diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 5e043f1fd62c..935d9463fd3f 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -152,6 +152,32 @@ TDX_TEST(verify_td_msr_write, guest_msr_write)
 	TEST_ASSERT_EQ(vcpu_get_msr(vcpu, MSR_IA32_POWER_CTL), TEST_MSR_DATA_VALUE);
 }
 
+static void guest_msr_read(void)
+{
+	u64 data = 0, ret;
+
+	ret = tdx_msr_read(MSR_IA32_MISC_ENABLE, &data);
+	GUEST_ASSERT(!ret);
+	GUEST_ASSERT_EQ(data, TEST_MSR_DATA_VALUE);
+
+	ret = tdx_msr_read(MSR_IA32_POWER_CTL, &data);
+	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
+
+	GUEST_DONE();
+}
+
+TDX_TEST(verify_td_msr_read, guest_msr_read)
+{
+	struct ucall uc;
+
+	apply_tdx_msr_test_filter(vm);
+
+	vcpu_set_msr(vcpu, MSR_IA32_MISC_ENABLE, TEST_MSR_DATA_VALUE);
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
+}
+
 int main(int argc, char **argv)
 {
 	TEST_REQUIRE(is_tdx_supported());

-- 
2.56.1.915.g69d5ec7298-goog

