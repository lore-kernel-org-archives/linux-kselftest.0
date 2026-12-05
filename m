Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431158;
	b=oi6UUvDngzYuhOxHUG8A8ZBad4wy/OguWn3WEuNh2VUThEgCZobGIZmJt+dNVEk7qefw
	 bMWQNaajiNOaGYMwVNmfkn/bKiT0qGqpKXpHMB9UUmU88FzPPE42PZYGpQG9mAwlmxuWw
	 3xThEkz0TEzPjgFvyalWI+KqabuVkf5MiFHJSSZ7+rbLyd8CUl5BoXg1UNM6jfFk7HVpk
	 u7zWU+SWyreL219nCQ/tB2sQm77yYRj/05F1R03AHtvp+hgjn4ETg/BJ7dX0/BxMROf17
	 gj5uWeDRddDv7+3TZZpgAPkAGeTnAKpq/GFy9MCZ5FmmUlzaO4Ofetz5zCMTtfIGi/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uJEZ5XllMOnHzYZDIVq91CVvd6+Lzov95qNOZcbUUo8=;
	b=b8wtr+RVRZUuH/xdQRUfEynFKjJMd3GT0caPIA22Tczi+77b14+pZ3gbAmAKD2Er/PqN
	 JQNsV87++yfqXu9YpIVyGGbwpdxGU30nOF3m95bTOIjXwL37EPulO1eEJrI1B2LOiKxcL
	 v8yA7FH5E05/wq33ykCzUJHeNkY361lLb2/LyCDS2Jb/Tfdo6MFn8jaMtZl8t+LAGL0/9
	 PsdQhCUOjbOp5BfuBWaRqZr7KqOIgUmMAASL2AX8/0X8Jb2+waBne3fUut4dfNyqwfaUF
	 dZrtrpYrJraZBu7rxU+kacz1JEg+QTjuVk0ULQ6+09E0kbBSgQ6jLGnILC6JXyJUIGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ViXELOxy;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBCC60A3839
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 00:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBCC60A3839
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ViXELOxy
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0329e57eeso14592645ad.3
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 16:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431157; x=1797035957; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJEZ5XllMOnHzYZDIVq91CVvd6+Lzov95qNOZcbUUo8=;
        b=ViXELOxyYCNjatql4pCy9g67wDRQ6e5KzRU5Egtzzw/a0s9jFo7PexMFHQaUsxvlHk
         iXEVeE3m1tvGMU2ZlGFgOFMEkbysX0KXPzZ0TlBBPZx7fKbQANsHX/J0NfkVuspjANoM
         YANWah+9Yzl+WGZYl8eZqU4efEq7MHg+K0EktT7Db4Qc2u6sux8peKJ8KELvWKFMb/Zs
         8YeHXo2cfY0rCFPkdBSZCs6oAEKkVsLebuT/y7yJnJ+yZX0/80pjImmKL9XsCsdU52N2
         ep6ty7u8ZlrW0wirGKcsU8/0JLpbrNtUVbe/+ep56Cr9H5hFdBHaRsdGju9zIDfWRgM8
         T8Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431157; x=1797035957;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uJEZ5XllMOnHzYZDIVq91CVvd6+Lzov95qNOZcbUUo8=;
        b=grANHeV1F5iPEtW1rguX2Sclc4ZbRkR6OhtP7qBW5MM5PW3WTdU+0aahOs2zDa6KNv
         Atz6GaEJ9K77RbjXOXJ6OFPyp/B3jSUACpkdKA/h1uPAU84+B8gC5RzMsUz7+EgF/C40
         OoZvDyTzLhQGzU2bwzRQb6Rtf2s9FW5IFgkt8rV3onnCRw1i2koPf0+YhNUFYChw/l7z
         cN/Mp0louUPn9S3TgL66dWpYhzbiAdjyah5dcBEavKKoumOfP3E9GnkxLXpwOcFwoGyU
         RPvlwKROH5OwD3EiUjdp56oqeFg8V/bBofyzBfG0qJvorHtTtMHGTzqu2LJSfGB2fQir
         CGyw==
X-Forwarded-Encrypted: i=1; AL+hErG8zYM/FixQyaEBuaFLcn5N6X7V98mwHUNYHq+d8Oqh33/LgQnSyhjPWxOqnjbmN1kFVdb5SXg65bQmhDFbXJQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+70JzflteZ+j37tLLwG0hPD080LV0iXjwgulAQslHVhbr4L5+Y
	yscks/WDaIm1cr1VlhLaeoC3trC8GlW9uxKMGBaBGlodKFd7IBbei4nKiweZBjWy8lHsafjtnm/
	mCKVGrw==
X-Received: from plhj7.prod.google.com ([2002:a17:903:247:b0:2f0:f191:89ae])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:ce82:b0:2ef:ced4:35e8
 with SMTP id d9443c01a7336-2f1ba223741mr35096515ad.52.1796431156829; Fri, 04
 Dec 2026 16:39:16 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:44 +0000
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=3844;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=FAC1XdYK+MFO1LLwwpxy7loBzm5IfeVjCxBZQul9xNo=; b=XxXhtLG4UNYnPg/nOoDr4pLPzZApI4DUmaQsJFZdhooY0tZplSSOySMmsB965ThLif8cuQhqv
 mghshLTEGN1CdXRbYrQ6/oK0dHU/GobFEXaedS3r32gUR6Ap+Q9hUQi
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-9-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 9/9] KVM: selftests: TDX: Add TDX CPUID leaf 0x1 test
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

Add a test that verifies KVM's TDX CPUID/XFAM setup (KVM_TDX_INIT_VM)
and vCPU ID initialization (KVM_TDX_INIT_VCPU) through CPUID leaf 0x1
executed inside a TD guest.

Co-developed-by: Isaku Yamahata <isaku.yamahata@intel.com>
Signed-off-by: Isaku Yamahata <isaku.yamahata@intel.com>
Signed-off-by: Sagi Shahar <sagis@google.com>
Co-developed-by: Lisa Wang <wyihan@google.com>
Signed-off-by: Lisa Wang <wyihan@google.com>
---
 .../testing/selftests/kvm/include/x86/processor.h  |  2 +
 tools/testing/selftests/kvm/x86/tdx_vm_test.c      | 45 ++++++++++++++++++++++
 2 files changed, 47 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/x86/processor.h b/tools/testing/selftests/kvm/include/x86/processor.h
index 3e4351ccb359..6da71c735077 100644
--- a/tools/testing/selftests/kvm/include/x86/processor.h
+++ b/tools/testing/selftests/kvm/include/x86/processor.h
@@ -170,6 +170,7 @@ struct kvm_x86_cpu_feature {
 #define	X86_FEATURE_MWAIT		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 3)
 #define	X86_FEATURE_VMX			KVM_X86_CPU_FEATURE(0x1, 0, ECX, 5)
 #define	X86_FEATURE_SMX			KVM_X86_CPU_FEATURE(0x1, 0, ECX, 6)
+#define X86_FEATURE_FMA			KVM_X86_CPU_FEATURE(0x1, 0, ECX, 12)
 #define	X86_FEATURE_PDCM		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 15)
 #define	X86_FEATURE_PCID		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 17)
 #define X86_FEATURE_X2APIC		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 21)
@@ -177,6 +178,7 @@ struct kvm_x86_cpu_feature {
 #define	X86_FEATURE_TSC_DEADLINE_TIMER	KVM_X86_CPU_FEATURE(0x1, 0, ECX, 24)
 #define	X86_FEATURE_XSAVE		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 26)
 #define	X86_FEATURE_OSXSAVE		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 27)
+#define X86_FEATURE_AVX			KVM_X86_CPU_FEATURE(0x1, 0, ECX, 28)
 #define	X86_FEATURE_RDRAND		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 30)
 #define	X86_FEATURE_HYPERVISOR		KVM_X86_CPU_FEATURE(0x1, 0, ECX, 31)
 #define X86_FEATURE_PAE			KVM_X86_CPU_FEATURE(0x1, 0, EDX, 6)
diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 80d1cb1f8d1a..5de0ffccf075 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -255,6 +255,51 @@ TDX_TEST(verify_td_mmio_read, guest_mmio_read)
 	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
 }
 
+static void guest_code_cpuid(void)
+{
+	u32 eax, ebx, ecx, edx;
+
+	cpuid(0x1, &eax, &ebx, &ecx, &edx);
+	GUEST_SYNC3((u64)eax, (u64)ebx, (u64)ecx);
+	GUEST_DONE();
+}
+
+TDX_TEST(verify_td_cpuid, guest_code_cpuid)
+{
+	u32 guest_max_addressable_ids, supported_max_addressable_ids;
+	const struct kvm_cpuid_entry2 *supported_entry;
+	u32 guest_initial_apic_id;
+	bool guest_fma, guest_avx;
+	u32 eax, ebx, ecx;
+	struct ucall uc;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_SYNC);
+	eax = uc.args[0];
+	ebx = uc.args[1];
+	ecx = uc.args[2];
+
+	supported_entry = get_cpuid_entry(kvm_get_supported_cpuid(), 1, 0);
+	guest_max_addressable_ids = (ebx >> 16) & 0xFF;
+	supported_max_addressable_ids = (supported_entry->ebx >> 16) & 0xFF;
+	guest_initial_apic_id = (ebx >> 24) & 0xFF;
+	guest_fma = !!(ecx & BIT(X86_FEATURE_FMA.bit));
+	guest_avx = !!(ecx & BIT(X86_FEATURE_AVX.bit));
+
+	/*
+	 * Verify KVM's TDX CPUID/XFAM setup (KVM_TDX_INIT_VM) and vCPU ID
+	 * initialization (KVM_TDX_INIT_VCPU) through guest CPUID leaf 0x1.
+	 */
+	TEST_ASSERT_EQ(eax, supported_entry->eax);
+	TEST_ASSERT_EQ(guest_max_addressable_ids, supported_max_addressable_ids);
+	TEST_ASSERT_EQ(guest_initial_apic_id, vcpu->id);
+	TEST_ASSERT_EQ(guest_fma, false);
+	TEST_ASSERT_EQ(guest_avx, false);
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

